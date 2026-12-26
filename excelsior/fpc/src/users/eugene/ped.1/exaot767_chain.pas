unit ExAot767_chain;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/chain.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init767(var Image: TCodeModule);
procedure Run767(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init767(var Image: TCodeModule);
  const DataBytes: array[0..235] of Byte = (
    99,104,97,105,110,0,0,0,37,49,53,115,0,0,0,0,32,45,32,37,45,49,53,115,0,0,0,0,32,58,32,37,
    100,32,37,100,32,37,100,32,61,32,37,100,92,110,0,0,92,110,0,0,37,51,100,45,37,45,49,53,115,0,0,0,
    92,110,0,0,59,92,110,0,37,115,92,110,0,0,0,0,92,110,0,0,32,32,32,32,32,32,32,32,0,0,0,0,
    37,52,100,32,37,45,49,52,115,0,0,0,92,110,0,0,45,0,0,0,92,110,0,0,99,104,97,105,110,32,60,102,
    105,108,101,32,110,97,109,101,62,32,91,45,99,118,105,116,93,0,0,0,46,99,111,110,0,0,0,0,67,114,101,97,
    116,101,32,110,101,119,32,109,111,100,101,108,32,63,0,0,87,114,105,116,101,32,109,111,100,105,102,105,101,100,32,109,
    111,100,101,108,32,63,0,0,36,92,110,0,106,1,0,0,16,0,0,0,185,0,0,0,91,1,0,0,3,0,0,0,
    4,0,0,0,2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'chain'; Path := Name+'.pas';
    Pool := 51; Procs := 4; Code := Procs;
    Multi := 2; Extra := 8;
    Globals := 17; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 620;
    Imports[1].Target := 619;
    Imports[2].Target := 852;
    Imports[3].Target := 845;
    Imports[4].Target := 849;
  end end;

procedure Run767(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B16, B35, B43, B58, B60, B82, B98, B113, B125, B145, B159, B164, B174, B184;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      16: goto B16;
      35: goto B35;
      43: goto B43;
      58: goto B58;
      60: goto B60;
      82: goto B82;
      98: goto B98;
      113: goto B113;
      125: goto B125;
      145: goto B145;
      159: goto B159;
      164: goto B164;
      174: goto B174;
      184: goto B184;
    else D.Trap('invalid continuation') end;
  B16:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Pool()+2;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (4));
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 35;
    D.Invoke(D.Target(1),12);
    Exit;
  B35:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(60); goto B60 end else begin D.Step(43); goto B43 end;
  B43:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 58;
    D.Invoke(D.Target(1),12);
    Exit;
  B58:
    D.Release(1);
    begin D.Step(60); goto B60 end;
  B60:
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Store(v8);
    D.Store(0);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 82;
    D.Invoke(D.Target(1),12);
    Exit;
  B82:
    D.Release(4);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(159); goto B159 end else begin D.Step(98); goto B98 end;
  B98:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 > 3);
    if v6=0 then begin D.Step(125); goto B125 end else begin D.Step(113); goto B113 end;
  B113:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 125;
    D.Invoke(D.Target(1),12);
    Exit;
  B125:
    v1 := D.Pool()+13;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) + (7));
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 145;
    D.Invoke(D.Target(1),12);
    Exit;
  B145:
    D.Release(2);
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(98); goto B98 end else begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(174); goto B174 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Pool()+16;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 174;
    D.Invoke(D.Target(1),12);
    Exit;
  B174:
    v1 := D.Pool()+17;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 184;
    D.Invoke(D.Target(1),12);
    Exit;
  B184:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B185, B204, B220, B225, B237, B241, B254, B283, B297, B302, B312, B317, B327, B336, B346;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      185: goto B185;
      204: goto B204;
      220: goto B220;
      225: goto B225;
      237: goto B237;
      241: goto B241;
      254: goto B254;
      283: goto B283;
      297: goto B297;
      302: goto B302;
      312: goto B312;
      317: goto B317;
      327: goto B327;
      336: goto B336;
      346: goto B346;
    else D.Trap('invalid continuation') end;
  B185:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Pool()+18;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (7));
    D.Store(v5);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 204;
    D.Invoke(D.Target(1),12);
    Exit;
  B204:
    D.Release(1);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(297); goto B297 end else begin D.Step(220); goto B220 end;
  B220:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(237); goto B237 end else begin D.Step(225); goto B225 end;
  B225:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Pool()+20;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 237;
    D.Invoke(D.Target(1),12);
    Exit;
  B237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(254); goto B254 end else begin D.Step(241); goto B241 end;
  B241:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Pool()+21;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 254;
    D.Invoke(D.Target(1),12);
    Exit;
  B254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Pool()+24;
    v6 := D.Reserve(0);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (1));
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v11) + (4));
    D.Store(v12);
    D.ResultWord(v5);
    D.ResultWord(9);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 283;
    D.Invoke(D.Target(1),12);
    Exit;
  B283:
    D.Release(2);
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(220); goto B220 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(312); goto B312 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Pool()+27;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 312;
    D.Invoke(D.Target(1),12);
    Exit;
  B312:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 67;
    begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Pool()+28;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 327;
    D.Invoke(D.Target(1),12);
    Exit;
  B327:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(317); goto B317 end else begin D.Step(336); goto B336 end;
  B336:
    v1 := D.Pool()+29;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 346;
    D.Invoke(D.Target(1),12);
    Exit;
  B346:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B347, B350, B358, B361;
  var v1: LongInt;
  begin
    case PC of
      347: goto B347;
      350: goto B350;
      358: goto B358;
      361: goto B361;
    else D.Trap('invalid continuation') end;
  B347:
    PC := 350;
    D.Invoke(D.Target(1),14);
    Exit;
  B350:
    v1 := D.Pool()+30;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 358;
    D.Invoke(D.Target(1),16);
    Exit;
  B358:
    D.Finished^ := True;
    Exit;
  B361:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B362, B367, B372, B378, B384, B390, B394, B398, B399, B402, B407, B420, B423, B431, B434, B437, B442, B450, B455, B456, B459, B462, B465, B466, B467, B469, B476, B484, B486, B492, B495, B507, B516, B525, B535, B538, B550, B559, B568;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      362: goto B362;
      367: goto B367;
      372: goto B372;
      378: goto B378;
      384: goto B384;
      390: goto B390;
      394: goto B394;
      398: goto B398;
      399: goto B399;
      402: goto B402;
      407: goto B407;
      420: goto B420;
      423: goto B423;
      431: goto B431;
      434: goto B434;
      437: goto B437;
      442: goto B442;
      450: goto B450;
      455: goto B455;
      456: goto B456;
      459: goto B459;
      462: goto B462;
      465: goto B465;
      466: goto B466;
      467: goto B467;
      469: goto B469;
      476: goto B476;
      484: goto B484;
      486: goto B486;
      492: goto B492;
      495: goto B495;
      507: goto B507;
      516: goto B516;
      525: goto B525;
      535: goto B535;
      538: goto B538;
      550: goto B550;
      559: goto B559;
      568: goto B568;
    else D.Trap('invalid continuation') end;
  B362:
    D.Words[D.Global(4)] := 2147483520;
    PC := 367;
    D.Invoke(D.Target(2),3);
    Exit;
  B367:
    D.ResultWord(99);
    PC := 372;
    D.Invoke(D.Target(2),4);
    Exit;
  B372:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    D.ResultWord(118);
    PC := 378;
    D.Invoke(D.Target(2),4);
    Exit;
  B378:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(105);
    PC := 384;
    D.Invoke(D.Target(2),4);
    Exit;
  B384:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    D.ResultWord(116);
    PC := 390;
    D.Invoke(D.Target(2),4);
    Exit;
  B390:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    PC := 394;
    D.Invoke(D.Target(2),6);
    Exit;
  B394:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(402); goto B402 end else begin D.Step(398); goto B398 end;
  B398:
    PC := 399;
    D.Enter(3,D.Frame^);
    Exit;
  B399:
    D.Finished^ := True;
    Exit;
  B402:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 407;
    D.Invoke(D.Target(2),1);
    Exit;
  B407:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Global(2)];
    v4 := D.Pool()+37;
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 420;
    D.Invoke(D.Target(3),5);
    Exit;
  B420:
    v1 := D.Words[D.Global(5)];
    if v1=0 then begin D.Step(450); goto B450 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Pool()+39;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 431;
    D.Invoke(D.Target(1),36);
    Exit;
  B431:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(437); goto B437 end else begin D.Step(434); goto B434 end;
  B434:
    D.Finished^ := True;
    Exit;
  B437:
    v1 := D.Global(4);
    D.ResultWord(v1);
    PC := 442;
    D.Invoke(D.Target(5),1);
    Exit;
  B442:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Global(3)];
    D.ForwardWords(v2,v3,4);
    begin D.Step(456); goto B456 end;
  B450:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 455;
    D.Invoke(D.Target(5),7);
    Exit;
  B455:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Global(5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(467); goto B467 end end else begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Global(7)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(467); goto B467 end end else begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Words[D.Global(6)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(466); goto B466 end end else begin D.Step(465); goto B465 end;
  B465:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Argument();
    if v1=0 then begin D.Step(492); goto B492 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 476;
    D.Invoke(D.Target(4),1);
    Exit;
  B476:
    v1 := D.Pool()+44;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 484;
    D.Invoke(D.Target(1),36);
    Exit;
  B484:
    v1 := D.Argument();
    if v1=0 then begin D.Step(492); goto B492 end else begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 492;
    D.Invoke(D.Target(5),9);
    Exit;
  B492:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(535); goto B535 end else begin D.Step(495); goto B495 end;
  B495:
    D.Words[D.Global(9)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(10)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(525); goto B525 end else begin D.Step(507); goto B507 end;
  B507:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(9)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    PC := 516;
    D.Enter(1,D.Frame^);
    Exit;
  B516:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(507); goto B507 end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Pool()+50;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 535;
    D.Invoke(D.Target(1),12);
    Exit;
  B535:
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(568); goto B568 end else begin D.Step(538); goto B538 end;
  B538:
    D.Words[D.Global(9)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(10)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(568); goto B568 end else begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(9)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    PC := 559;
    D.Enter(2,D.Frame^);
    Exit;
  B559:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(550); goto B550 end else begin D.Step(568); goto B568 end;
  B568:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    16..184: Routine1;
    185..346: Routine2;
    347..361: Routine3;
    362..568: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
