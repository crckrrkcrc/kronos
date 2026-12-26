unit ExAot383_pedTools;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/pedTools.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init383(var Image: TCodeModule);
procedure Run383(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init383(var Image: TCodeModule);
  const DataBytes: array[0..491] of Byte = (
    112,101,100,84,111,111,108,115,0,0,0,0,84,111,111,108,32,124,32,32,83,105,122,101,32,32,124,32,68,101,102,108,
    101,99,116,32,40,88,44,89,41,32,124,32,86,105,97,115,32,115,105,122,101,32,124,32,86,105,97,115,32,100,101,102,
    108,101,99,116,32,32,124,32,68,114,105,108,108,105,110,103,32,116,111,111,108,0,0,0,32,37,51,100,32,124,37,99,
    37,50,100,46,37,36,51,100,32,124,0,0,37,99,37,50,100,46,37,36,51,100,32,0,37,99,37,50,100,46,37,36,
    51,100,124,0,32,37,99,37,50,100,46,37,36,51,100,32,32,32,124,0,37,99,37,50,100,46,37,36,51,100,32,0,
    37,99,37,50,100,46,37,36,51,100,124,0,32,32,37,52,100,0,0,0,101,2,0,0,107,2,0,0,114,2,0,0,
    121,2,0,0,128,2,0,0,135,2,0,0,142,2,0,0,0,0,0,0,32,32,37,52,100,0,0,0,37,50,100,46,
    37,36,51,100,0,0,0,0,20,5,0,0,27,5,0,0,32,5,0,0,37,5,0,0,44,5,0,0,49,5,0,0,
    54,5,0,0,87,3,0,0,102,3,0,0,115,3,0,0,128,3,0,0,143,3,0,0,156,3,0,0,169,3,0,0,
    0,0,0,0,112,101,100,32,116,111,111,108,115,62,32,0,46,116,111,111,108,115,0,0,104,119,0,0,114,0,0,0,
    73,79,32,101,114,114,111,114,58,32,37,37,115,46,0,0,102,6,0,0,106,6,0,0,123,6,0,0,110,6,0,0,
    87,97,114,110,105,110,103,58,32,99,97,110,39,116,32,114,101,97,100,32,116,111,111,108,115,32,102,114,111,109,32,102,
    105,108,101,32,112,101,100,46,116,111,111,108,115,32,46,46,46,92,110,0,112,101,100,46,116,111,111,108,115,0,0,0,
    114,0,0,0,214,6,0,0,68,5,0,0,56,0,0,0,1,2,0,0,56,2,0,0,68,2,0,0,80,2,0,0,
    156,2,0,0,180,2,0,0,208,2,0,0,247,2,0,0,254,2,0,0,22,3,0,0,149,6,0,0,3,0,0,0,
    25,0,0,0,2,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'pedTools'; Path := Name+'.pas';
    Pool := 105; Procs := 14; Code := Procs;
    Multi := 2; Extra := 281;
    Globals := 20; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 7;
    Imports[2].Target := 38;
    Imports[3].Target := 34;
    Imports[4].Target := 395;
    Imports[5].Target := 6;
    Imports[6].Target := 379;
  end end;

procedure Run383(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B56, B86, B94, B97, B100, B108, B114, B115, B140, B158, B166, B169, B208, B226, B234, B237, B276, B296, B304, B307, B346, B364, B372, B375, B414, B432, B440, B443, B482, B510;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      56: goto B56;
      86: goto B86;
      94: goto B94;
      97: goto B97;
      100: goto B100;
      108: goto B108;
      114: goto B114;
      115: goto B115;
      140: goto B140;
      158: goto B158;
      166: goto B166;
      169: goto B169;
      208: goto B208;
      226: goto B226;
      234: goto B234;
      237: goto B237;
      276: goto B276;
      296: goto B296;
      304: goto B304;
      307: goto B307;
      346: goto B346;
      364: goto B364;
      372: goto B372;
      375: goto B375;
      414: goto B414;
      432: goto B432;
      440: goto B440;
      443: goto B443;
      482: goto B482;
      510: goto B510;
    else D.Trap('invalid continuation') end;
  B56:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v7) * (25000));
    v9 := KronosDivide(v8,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := Ord(v9 < 0);
    if v10=0 then begin D.Step(94); goto B94 end else begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(97); goto B97 end;
  B94:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 99;
    begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(18);
    D.SaveValues();
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := KronosDivide(v4,1000,kdDiv);
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := KronosDivide(v6,1000,kdMod);
    D.Words[D.Check(Int64(v1)+3)] := v7;
    D.RestoreValues(v1);
    D.ResultWord(3);
    PC := 140;
    D.Invoke(D.Target(4),4);
    Exit;
  B140:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(166); goto B166 end else begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(169); goto B169 end;
  B166:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+27;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 208;
    D.Invoke(D.Target(4),5);
    Exit;
  B208:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(234); goto B234 end else begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(237); goto B237 end;
  B234:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+30;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 276;
    D.Invoke(D.Target(4),5);
    Exit;
  B276:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v3) * (25000));
    v5 := KronosDivide(v4,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(304); goto B304 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(307); goto B307 end;
  B304:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+33;
    D.ResultWord(v4);
    D.ResultWord(15);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 346;
    D.Invoke(D.Target(4),5);
    Exit;
  B346:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(372); goto B372 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(375); goto B375 end;
  B372:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+37;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 414;
    D.Invoke(D.Target(4),5);
    Exit;
  B414:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(440); goto B440 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 45;
    begin D.Step(443); goto B443 end;
  B440:
    D.Words[D.Check(D.Frame^+6)] := 32;
    begin D.Step(443); goto B443 end;
  B443:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+40;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := KronosDivide(v7,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := KronosDivide(v9,1000,kdMod);
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 482;
    D.Invoke(D.Target(4),5);
    Exit;
  B482:
    D.Release(5);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 99;
    v4 := D.Pool()+43;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 510;
    D.Invoke(D.Target(4),5);
    Exit;
  B510:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B513, B527, B531, B533, B534, B539, B543, B547, B552, B556, B558, B559, B561, B567;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      513: goto B513;
      527: goto B527;
      531: goto B531;
      533: goto B533;
      534: goto B534;
      539: goto B539;
      543: goto B543;
      547: goto B547;
      552: goto B552;
      556: goto B556;
      558: goto B558;
      559: goto B559;
      561: goto B561;
      567: goto B567;
    else D.Trap('invalid continuation') end;
  B513:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 < 1);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(531); goto B531 end end else begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 23);
    D.ResultWord(v2);
    begin D.Step(531); goto B531 end;
  B531:
    v1 := D.Argument();
    if v1=0 then begin D.Step(534); goto B534 end else begin D.Step(533); goto B533 end;
  B533:
    D.ReturnFrame();
    Exit;
  B534:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 539;
    D.Invoke(D.Target(6),8);
    Exit;
  B539:
    D.ResultWord(13);
    PC := 543;
    D.Invoke(D.Target(6),1);
    Exit;
  B543:
    D.ResultWord(0);
    PC := 547;
    D.Invoke(D.Target(6),13);
    Exit;
  B547:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(556); goto B556 end end else begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 31);
    D.ResultWord(v2);
    begin D.Step(556); goto B556 end;
  B556:
    v1 := D.Argument();
    if v1=0 then begin D.Step(559); goto B559 end else begin D.Step(558); goto B558 end;
  B558:
    D.ReturnFrame();
    Exit;
  B559:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 561;
    D.Enter(2,D.Frame^);
    Exit;
  B561:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(99);
    PC := 567;
    D.Invoke(D.Target(6),2);
    Exit;
  B567:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B568, B575, B579;
  begin
    case PC of
      568: goto B568;
      575: goto B575;
      579: goto B579;
    else D.Trap('invalid continuation') end;
  B568:
    D.Reserve(1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 575;
    D.Invoke(D.Target(6),8);
    Exit;
  B575:
    D.ResultWord(1);
    PC := 579;
    D.Invoke(D.Target(6),24);
    Exit;
  B579:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B580, B587, B591;
  begin
    case PC of
      580: goto B580;
      587: goto B587;
      591: goto B591;
    else D.Trap('invalid continuation') end;
  B580:
    D.Reserve(1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 587;
    D.Invoke(D.Target(6),8);
    Exit;
  B587:
    D.ResultWord(1);
    PC := 591;
    D.Invoke(D.Target(6),26);
    Exit;
  B591:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B592, B610, B613, B618, B619, B625, B626, B632, B633, B639, B640, B646, B647, B653, B654, B660, B661, B667;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      592: goto B592;
      610: goto B610;
      613: goto B613;
      618: goto B618;
      619: goto B619;
      625: goto B625;
      626: goto B626;
      632: goto B632;
      633: goto B633;
      639: goto B639;
      640: goto B640;
      646: goto B646;
      647: goto B647;
      653: goto B653;
      654: goto B654;
      660: goto B660;
      661: goto B661;
      667: goto B667;
    else D.Trap('invalid continuation') end;
  B592:
    D.Reserve(2);
    v1 := D.Pool()+45;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := Ord((v6>=0) and (v6<=6));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(661); goto B661 end else begin D.Step(610); goto B610 end;
  B610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 618;
    D.Invoke(D.Target(6),8);
    Exit;
  B618:
    D.ReturnFrame();
    Exit;
  B619:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 625;
    D.Invoke(D.Target(6),8);
    Exit;
  B625:
    D.ReturnFrame();
    Exit;
  B626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 632;
    D.Invoke(D.Target(6),8);
    Exit;
  B632:
    D.ReturnFrame();
    Exit;
  B633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 639;
    D.Invoke(D.Target(6),8);
    Exit;
  B639:
    D.ReturnFrame();
    Exit;
  B640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 646;
    D.Invoke(D.Target(6),8);
    Exit;
  B646:
    D.ReturnFrame();
    Exit;
  B647:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(51);
    PC := 653;
    D.Invoke(D.Target(6),8);
    Exit;
  B653:
    D.ReturnFrame();
    Exit;
  B654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(59);
    PC := 660;
    D.Invoke(D.Target(6),8);
    Exit;
  B660:
    D.ReturnFrame();
    Exit;
  B661:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 667;
    D.Invoke(D.Target(6),8);
    Exit;
  B667:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B668, B673, B680, B682, B683, B684, B691;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      668: goto B668;
      673: goto B673;
      680: goto B680;
      682: goto B682;
      683: goto B683;
      684: goto B684;
      691: goto B691;
    else D.Trap('invalid continuation') end;
  B668:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(684); goto B684 end else begin D.Step(673); goto B673 end;
  B673:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(4);
    Dec(D.Words[D.Check(v2)],1);
    PC := 680;
    D.Enter(4,D.Frame^);
    Exit;
  B680:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 682;
    D.Enter(3,D.Frame^);
    Exit;
  B682:
    PC := 683;
    D.Enter(6,D.Frame^);
    Exit;
  B683:
    D.ReturnFrame();
    Exit;
  B684:
    v1 := D.Global(6);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    PC := 691;
    D.Invoke(D.Target(6),19);
    Exit;
  B691:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B692, B699, B706, B710, B711, B712, B719;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      692: goto B692;
      699: goto B699;
      706: goto B706;
      710: goto B710;
      711: goto B711;
      712: goto B712;
      719: goto B719;
    else D.Trap('invalid continuation') end;
  B692:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Check(Int64(v2)+22);
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(712); goto B712 end else begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(4);
    Inc(D.Words[D.Check(v2)],1);
    PC := 706;
    D.Enter(5,D.Frame^);
    Exit;
  B706:
    v1 := D.Words[D.Global(4)];
    v2 := D.Check(Int64(v1)+22);
    D.ResultWord(v2);
    PC := 710;
    D.Enter(3,D.Frame^);
    Exit;
  B710:
    PC := 711;
    D.Enter(6,D.Frame^);
    Exit;
  B711:
    D.ReturnFrame();
    Exit;
  B712:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    PC := 719;
    D.Invoke(D.Target(6),21);
    Exit;
  B719:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B720, B727, B735, B746, B748, B757, B758;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      720: goto B720;
      727: goto B727;
      735: goto B735;
      746: goto B746;
      748: goto B748;
      757: goto B757;
      758: goto B758;
    else D.Trap('invalid continuation') end;
  B720:
    D.Reserve(2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 727;
    D.Invoke(D.Target(6),8);
    Exit;
  B727:
    v1 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(73);
    PC := 735;
    D.Invoke(D.Target(6),2);
    Exit;
  B735:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Check(Int64(v2)+22);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(757); goto B757 end else begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 748;
    D.Enter(3,D.Frame^);
    Exit;
  B748:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(746); goto B746 end else begin D.Step(757); goto B757 end;
  B757:
    PC := 758;
    D.Enter(6,D.Frame^);
    Exit;
  B758:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B759, B762;
  var v1: LongInt;
  begin
    case PC of
      759: goto B759;
      762: goto B762;
    else D.Trap('invalid continuation') end;
  B759:
    PC := 762;
    D.Invoke(D.Target(3),5);
    Exit;
  B762:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B766, B773, B777, B779, B785, B789;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      766: goto B766;
      773: goto B773;
      777: goto B777;
      779: goto B779;
      785: goto B785;
      789: goto B789;
    else D.Trap('invalid continuation') end;
  B766:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 32);
    if v3=0 then begin D.ResultWord(0); begin D.Step(777); goto B777 end end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 126);
    D.ResultWord(v2);
    begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(789); goto B789 end end else begin D.Step(779); goto B779 end;
  B779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 160);
    if v2=0 then begin D.ResultWord(0); begin D.Step(789); goto B789 end end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(789); goto B789 end;
  B789:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B790, B808, B812, B814, B815, B816, B835, B852, B855, B870, B883, B896, B911, B924, B937, B942, B943, B948, B972, B976, B1011, B1013, B1015, B1017, B1023, B1027, B1029, B1035, B1041, B1045, B1047, B1052, B1056, B1065, B1066, B1068, B1069, B1075, B1085, B1090, B1102, B1105, B1115, B1125, B1143, B1153, B1158, B1168, B1178, B1199, B1204, B1213, B1218, B1227, B1236, B1246, B1248, B1249, B1258, B1288, B1291, B1297, B1300, B1307, B1312, B1317, B1324, B1329, B1334, B1343, B1344, B1346, B1347;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      790: goto B790;
      808: goto B808;
      812: goto B812;
      814: goto B814;
      815: goto B815;
      816: goto B816;
      835: goto B835;
      852: goto B852;
      855: goto B855;
      870: goto B870;
      883: goto B883;
      896: goto B896;
      911: goto B911;
      924: goto B924;
      937: goto B937;
      942: goto B942;
      943: goto B943;
      948: goto B948;
      972: goto B972;
      976: goto B976;
      1011: goto B1011;
      1013: goto B1013;
      1015: goto B1015;
      1017: goto B1017;
      1023: goto B1023;
      1027: goto B1027;
      1029: goto B1029;
      1035: goto B1035;
      1041: goto B1041;
      1045: goto B1045;
      1047: goto B1047;
      1052: goto B1052;
      1056: goto B1056;
      1065: goto B1065;
      1066: goto B1066;
      1068: goto B1068;
      1069: goto B1069;
      1075: goto B1075;
      1085: goto B1085;
      1090: goto B1090;
      1102: goto B1102;
      1105: goto B1105;
      1115: goto B1115;
      1125: goto B1125;
      1143: goto B1143;
      1153: goto B1153;
      1158: goto B1158;
      1168: goto B1168;
      1178: goto B1178;
      1199: goto B1199;
      1204: goto B1204;
      1213: goto B1213;
      1218: goto B1218;
      1227: goto B1227;
      1236: goto B1236;
      1246: goto B1246;
      1248: goto B1248;
      1249: goto B1249;
      1258: goto B1258;
      1288: goto B1288;
      1291: goto B1291;
      1297: goto B1297;
      1300: goto B1300;
      1307: goto B1307;
      1312: goto B1312;
      1317: goto B1317;
      1324: goto B1324;
      1329: goto B1329;
      1334: goto B1334;
      1343: goto B1343;
      1344: goto B1344;
      1346: goto B1346;
      1347: goto B1347;
    else D.Trap('invalid continuation') end;
  B790:
    D.Reserve(10);
    v1 := D.Pool()+58;
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Pool()+65;
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(812); goto B812 end end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 > 31);
    D.ResultWord(v2);
    begin D.Step(812); goto B812 end;
  B812:
    v1 := D.Argument();
    if v1=0 then begin D.Step(816); goto B816 end else begin D.Step(814); goto B814 end;
  B814:
    PC := 815;
    D.Enter(10,D.Frame^);
    Exit;
  B815:
    D.ReturnFrame();
    Exit;
  B816:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Pool()+52;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 835;
    D.Invoke(D.Target(4),4);
    Exit;
  B835:
    D.Release(2);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := Ord((v5>=0) and (v5<=6));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(942); goto B942 end else begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B855:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := LongInt(Int64(v3) + (v3));
    v5 := KronosDivide(v4,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(943); goto B943 end;
  B870:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(943); goto B943 end;
  B883:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(943); goto B943 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := LongInt(Int64(v3) + (v3));
    v5 := KronosDivide(v4,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(943); goto B943 end;
  B911:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(943); goto B943 end;
  B924:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(943); goto B943 end;
  B937:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(943); goto B943 end;
  B942:
    v1 := D.Argument();
    begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.Step(976); goto B976 end else begin D.Step(948); goto B948 end;
  B948:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+53;
    D.ResultWord(v4);
    D.ResultWord(5);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 972;
    D.Invoke(D.Target(4),5);
    Exit;
  B972:
    D.Release(3);
    begin D.Step(1013); goto B1013 end;
  B976:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+55;
    D.ResultWord(v4);
    D.ResultWord(8);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := KronosDivide(v6,1000,kdDiv);
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := KronosDivide(v8,1000,kdMod);
    D.Words[D.Check(Int64(v5)+1)] := v9;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1011;
    D.Invoke(D.Target(4),5);
    Exit;
  B1011:
    D.Release(4);
    begin D.Step(1013); goto B1013 end;
  B1013:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 1015;
    D.Enter(11,D.Frame^);
    Exit;
  B1015:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1068); goto B1068 end else begin D.Step(1017); goto B1017 end;
  B1017:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1027); goto B1027 end end else begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1045); goto B1045 end end else begin D.Step(1029); goto B1029 end;
  B1029:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 32);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1045); goto B1045 end end else begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 46);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1045); goto B1045 end end else begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 45);
    D.ResultWord(v2);
    begin D.Step(1045); goto B1045 end;
  B1045:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1065); goto B1065 end else begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(1065); goto B1065 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 1056;
    D.Invoke(D.Target(6),1);
    Exit;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1065); goto B1065 end;
  B1065:
    PC := 1066;
    D.Enter(10,D.Frame^);
    Exit;
  B1066:
    begin D.Step(1013); goto B1013 end;
  B1068:
    PC := 1069;
    D.Enter(6,D.Frame^);
    Exit;
  B1069:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1075); goto B1075 end;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(1090); goto B1090 end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1075); goto B1075 end;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 45);
    D.Words[D.Check(D.Frame^+9)] := v4;
    if v4=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1102); goto B1102 end;
  B1102:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1105); goto B1105 end;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 48);
    if v4=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := LongInt(Int64(v2) + (v5));
    v7 := LongInt(Int64(v6) - (48));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(1105); goto B1105 end;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 46);
    if v4=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1153); goto B1153 end;
  B1153:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1158); goto B1158 end;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 48);
    if v4=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1168); goto B1168 end;
  B1168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1178); goto B1178 end;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := LongInt(Int64(v2) + (v5));
    v7 := LongInt(Int64(v6) - (48));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(1158); goto B1158 end;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(1213); goto B1213 end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := KronosDivide(v1,10,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(1199); goto B1199 end;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) * (10));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(1213); goto B1213 end;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 5;
    v2 := Ord(v1 <= 5);
    if v2=0 then begin D.Step(1258); goto B1258 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 32);
    if v4=0 then begin D.Step(1249); goto B1249 end else begin D.Step(1246); goto B1246 end;
  B1246:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1248;
    D.Enter(3,D.Frame^);
    Exit;
  B1248:
    D.ReturnFrame();
    Exit;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1258); goto B1258 end;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := KronosDivide(v1,100,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(Int64(v2) * (1000));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := LongInt(Int64(v5) * (960));
    v7 := LongInt(Int64(v6) + (12500));
    v8 := KronosDivide(v7,25000,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    if v9=0 then begin D.Step(1291); goto B1291 end else begin D.Step(1288); goto B1288 end;
  B1288:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1291); goto B1291 end;
  B1291:
    v1 := D.Words[D.Global(5)];
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1343); goto B1343 end else begin D.Step(1297); goto B1297 end;
  B1297:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1344); goto B1344 end;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1344); goto B1344 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(1344); goto B1344 end;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(1344); goto B1344 end;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(1344); goto B1344 end;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    begin D.Step(1344); goto B1344 end;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := KronosDivide(v2,1000,kdDiv);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(1344); goto B1344 end;
  B1343:
    v1 := D.Argument();
    begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1346;
    D.Enter(3,D.Frame^);
    Exit;
  B1346:
    PC := 1347;
    D.Enter(6,D.Frame^);
    Exit;
  B1347:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1348, B1369, B1373, B1374, B1392, B1395, B1401, B1402, B1408, B1419, B1423, B1433, B1437, B1449, B1467, B1475, B1489, B1496, B1504, B1509, B1514, B1516, B1522, B1534, B1539, B1547, B1552, B1557, B1559, B1565, B1567, B1573, B1594, B1602, B1605, B1606, B1608, B1609, B1612, B1618, B1622, B1623, B1624, B1626, B1635, B1638, B1639, B1640, B1642, B1643, B1644, B1646, B1651, B1655, B1656, B1659, B1664, B1668, B1669, B1672, B1675, B1677, B1678, B1681, B1682;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1348: goto B1348;
      1369: goto B1369;
      1373: goto B1373;
      1374: goto B1374;
      1392: goto B1392;
      1395: goto B1395;
      1401: goto B1401;
      1402: goto B1402;
      1408: goto B1408;
      1419: goto B1419;
      1423: goto B1423;
      1433: goto B1433;
      1437: goto B1437;
      1449: goto B1449;
      1467: goto B1467;
      1475: goto B1475;
      1489: goto B1489;
      1496: goto B1496;
      1504: goto B1504;
      1509: goto B1509;
      1514: goto B1514;
      1516: goto B1516;
      1522: goto B1522;
      1534: goto B1534;
      1539: goto B1539;
      1547: goto B1547;
      1552: goto B1552;
      1557: goto B1557;
      1559: goto B1559;
      1565: goto B1565;
      1567: goto B1567;
      1573: goto B1573;
      1594: goto B1594;
      1602: goto B1602;
      1605: goto B1605;
      1606: goto B1606;
      1608: goto B1608;
      1609: goto B1609;
      1612: goto B1612;
      1618: goto B1618;
      1622: goto B1622;
      1623: goto B1623;
      1624: goto B1624;
      1626: goto B1626;
      1635: goto B1635;
      1638: goto B1638;
      1639: goto B1639;
      1640: goto B1640;
      1642: goto B1642;
      1643: goto B1643;
      1644: goto B1644;
      1646: goto B1646;
      1651: goto B1651;
      1655: goto B1655;
      1656: goto B1656;
      1659: goto B1659;
      1664: goto B1664;
      1668: goto B1668;
      1669: goto B1669;
      1672: goto B1672;
      1675: goto B1675;
      1677: goto B1677;
      1678: goto B1678;
      1681: goto B1681;
      1682: goto B1682;
    else D.Trap('invalid continuation') end;
  B1348:
    D.Reserve(5);
    v1 := D.Pool()+84;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1369;
    D.Invoke(D.Target(6),8);
    Exit;
  B1369:
    D.ResultWord(0);
    PC := 1373;
    D.Invoke(D.Target(6),12);
    Exit;
  B1373:
    PC := 1374;
    D.Enter(9,D.Frame^);
    Exit;
  B1374:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+72;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1392;
    D.Invoke(D.Target(4),4);
    Exit;
  B1392:
    D.Release(2);
    PC := 1395;
    D.Enter(10,D.Frame^);
    Exit;
  B1395:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 = 144);
    if v2=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1401); goto B1401 end;
  B1401:
    PC := 1402;
    D.Enter(10,D.Frame^);
    Exit;
  B1402:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 = 144);
    if v2=0 then begin D.Step(1623); goto B1623 end else begin D.Step(1408); goto B1408 end;
  B1408:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1419;
    D.Invoke(D.Target(6),8);
    Exit;
  B1419:
    D.ResultWord(0);
    PC := 1423;
    D.Invoke(D.Target(6),13);
    Exit;
  B1423:
    v1 := D.Pool()+73;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1433;
    D.Invoke(D.Target(1),1);
    Exit;
  B1433:
    D.ResultWord(13);
    PC := 1437;
    D.Invoke(D.Target(6),1);
    Exit;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1449;
    D.Invoke(D.Target(4),7);
    Exit;
  B1449:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+76;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1467;
    D.Invoke(D.Target(4),5);
    Exit;
  B1467:
    D.Release(2);
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 62);
    if v2=0 then begin D.Step(1516); goto B1516 end else begin D.Step(1475); goto B1475 end;
  B1475:
    v1 := D.Check(D.Frame^+7);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+78;
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 1489;
    D.Invoke(D.Target(7),2);
    Exit;
  B1489:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1496); goto B1496 end;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 1504;
    D.Invoke(D.Target(7),31);
    Exit;
  B1504:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1509); goto B1509 end;
  B1509:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1514;
    D.Invoke(D.Target(7),3);
    Exit;
  B1514:
    begin D.Step(1567); goto B1567 end;
  B1516:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 60);
    if v2=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1522); goto B1522 end;
  B1522:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+79;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1534;
    D.Invoke(D.Target(7),1);
    Exit;
  B1534:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(1547); goto B1547 end else begin D.Step(1539); goto B1539 end;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 1547;
    D.Invoke(D.Target(7),30);
    Exit;
  B1547:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1552); goto B1552 end;
  B1552:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1557;
    D.Invoke(D.Target(7),3);
    Exit;
  B1557:
    begin D.Step(1567); goto B1567 end;
  B1559:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 101);
    if v2=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1565); goto B1565 end;
  B1565:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1606); goto B1606 end else begin D.Step(1573); goto B1573 end;
  B1573:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.ExternalWord(D.Target(7),9);
    v4 := D.Pool()+80;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1594;
    D.Invoke(D.Target(5),6);
    Exit;
  B1594:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1602;
    D.Invoke(D.Target(6),2);
    Exit;
  B1602:
    PC := 1605;
    D.Invoke(D.Target(3),5);
    Exit;
  B1605:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    begin D.Step(1606); goto B1606 end;
  B1606:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1608;
    D.Enter(3,D.Frame^);
    Exit;
  B1608:
    PC := 1609;
    D.Enter(6,D.Frame^);
    Exit;
  B1609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1623); goto B1623 end else begin D.Step(1612); goto B1612 end;
  B1612:
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 1618;
    D.Invoke(D.Target(6),8);
    Exit;
  B1618:
    D.ResultWord(0);
    PC := 1622;
    D.Invoke(D.Target(6),12);
    Exit;
  B1622:
    D.ReturnFrame();
    Exit;
  B1623:
    PC := 1624;
    D.Enter(10,D.Frame^);
    Exit;
  B1624:
    begin D.Step(1395); goto B1395 end;
  B1626:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) - (128));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1672); goto B1672 end else begin D.Step(1635); goto B1635 end;
  B1635:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1638:
    PC := 1639;
    D.Enter(7,D.Frame^);
    Exit;
  B1639:
    PC := 1640;
    D.Enter(10,D.Frame^);
    Exit;
  B1640:
    begin D.Step(1395); goto B1395 end;
  B1642:
    PC := 1643;
    D.Enter(8,D.Frame^);
    Exit;
  B1643:
    PC := 1644;
    D.Enter(10,D.Frame^);
    Exit;
  B1644:
    begin D.Step(1395); goto B1395 end;
  B1646:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1651); goto B1651 end;
  B1651:
    v1 := D.Global(5);
    Dec(D.Words[D.Check(v1)],1);
    PC := 1655;
    D.Enter(6,D.Frame^);
    Exit;
  B1655:
    PC := 1656;
    D.Enter(10,D.Frame^);
    Exit;
  B1656:
    begin D.Step(1395); goto B1395 end;
  B1659:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(1668); goto B1668 end else begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    PC := 1668;
    D.Enter(6,D.Frame^);
    Exit;
  B1668:
    PC := 1669;
    D.Enter(10,D.Frame^);
    Exit;
  B1669:
    begin D.Step(1395); goto B1395 end;
  B1672:
    v1 := D.Argument();
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    PC := 1675;
    D.Enter(11,D.Frame^);
    Exit;
  B1675:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1681); goto B1681 end else begin D.Step(1677); goto B1677 end;
  B1677:
    PC := 1678;
    D.Enter(12,D.Frame^);
    Exit;
  B1678:
    begin D.Step(1395); goto B1395 end;
  B1681:
    PC := 1682;
    D.Enter(10,D.Frame^);
    Exit;
  B1682:
    begin D.Step(1395); goto B1395 end;
  end;
  procedure Routine13;
  label B1685, B1698, B1703, B1749;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1685: goto B1685;
      1698: goto B1698;
      1703: goto B1703;
      1749: goto B1749;
    else D.Trap('invalid continuation') end;
  B1685:
    D.Reserve(3);
    v1 := D.Pool()+88;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(51);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1698;
    D.Invoke(D.Target(6),5);
    Exit;
  B1698:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(1703); goto B1703 end;
  B1703:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+4)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+6)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v12) + (43981));
    D.Words[D.Check(Int64(v11)+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1749); goto B1749 end;
  B1749:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1750, B1765, B1770, B1778, B1783, B1788, B1794, B1795, B1800, B1817, B1818, B1827;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1750: goto B1750;
      1765: goto B1765;
      1770: goto B1770;
      1778: goto B1778;
      1783: goto B1783;
      1788: goto B1788;
      1794: goto B1794;
      1795: goto B1795;
      1800: goto B1800;
      1817: goto B1817;
      1818: goto B1818;
      1827: goto B1827;
    else D.Trap('invalid continuation') end;
  B1750:
    D.Words[D.Global(9)] := 2147483520;
    v1 := D.Global(9);
    v2 := D.Pool()+101;
    v3 := D.Pool()+104;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1765;
    D.Invoke(D.Target(7),1);
    Exit;
  B1765:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1770); goto B1770 end;
  B1770:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 1778;
    D.Invoke(D.Target(7),30);
    Exit;
  B1778:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(1788); goto B1788 end else begin D.Step(1783); goto B1783 end;
  B1783:
    v1 := D.Global(9);
    D.ResultWord(v1);
    PC := 1788;
    D.Invoke(D.Target(7),3);
    Exit;
  B1788:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1795); goto B1795 end else begin D.Step(1794); goto B1794 end;
  B1794:
    PC := 1795;
    D.Enter(13,D.Frame^);
    Exit;
  B1795:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 31;
    begin D.Step(1800); goto B1800 end;
  B1800:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(10)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Global(10)];
    v7 := LongInt(Int64(v6) + (43981));
    v8 := Ord(v5 <> v7);
    if v8=0 then begin D.Step(1818); goto B1818 end else begin D.Step(1817); goto B1817 end;
  B1817:
    PC := 1818;
    D.Enter(13,D.Frame^);
    Exit;
  B1818:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1800); goto B1800 end else begin D.Step(1827); goto B1827 end;
  B1827:
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    56..510: Routine2;
    513..567: Routine3;
    568..579: Routine4;
    580..591: Routine5;
    592..667: Routine6;
    668..691: Routine7;
    692..719: Routine8;
    720..758: Routine9;
    759..762: Routine10;
    766..789: Routine11;
    790..1347: Routine12;
    1348..1682: Routine1;
    1685..1749: Routine13;
    1750..1827: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
