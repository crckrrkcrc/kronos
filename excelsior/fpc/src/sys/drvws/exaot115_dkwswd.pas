unit ExAot115_DKwsWD;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/DKwsWD.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init115(var Image: TCodeModule);
procedure Run115(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init115(var Image: TCodeModule);
  const DataBytes: array[0..255] of Byte = (
    68,75,119,115,87,68,0,0,1,0,128,128,1,128,0,128,1,64,0,128,1,0,0,136,1,0,1,128,1,0,0,128,
    1,0,0,128,1,0,2,128,1,0,0,128,1,0,0,128,1,0,4,128,1,0,0,129,1,1,0,128,205,5,0,0,
    208,5,0,0,235,5,0,0,235,5,0,0,235,5,0,0,228,5,0,0,225,5,0,0,222,5,0,0,231,5,0,0,
    211,5,0,0,214,5,0,0,218,5,0,0,119,100,48,0,119,100,49,0,119,100,48,0,119,100,48,0,119,100,49,0,
    119,100,48,0,119,100,48,32,119,100,49,0,27,7,0,0,84,0,0,0,104,0,0,0,6,1,0,0,71,1,0,0,
    215,1,0,0,217,1,0,0,181,2,0,0,97,3,0,0,215,3,0,0,238,3,0,0,91,4,0,0,185,4,0,0,
    208,4,0,0,245,4,0,0,49,5,0,0,73,5,0,0,168,5,0,0,240,5,0,0,1,6,0,0,244,6,0,0,
    28,0,0,0,0,4,0,0,15,0,0,0,4,0,0,0,14,0,0,0,4,0,0,0,13,0,0,0,6,0,0,0);

  begin with Image do begin
    Name := 'DKwsWD'; Path := Name+'.pas';
    Pool := 35; Procs := 21; Code := Procs;
    Multi := 4; Extra := 1038;
    Globals := 36; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 50;
    Imports[2].Target := 58;
    Imports[3].Target := 56;
    Imports[4].Target := 0;
    Imports[5].Target := 55;
  end end;

procedure Run115(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B84, B97, B101;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      84: goto B84;
      97: goto B97;
      101: goto B101;
    else D.Trap('invalid continuation') end;
  B84:
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(101); goto B101 end else begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 101;
    D.Invoke(D.Target(2),12);
    Exit;
  B101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B104, B110, B116, B119, B121, B144, B145, B150, B157, B163, B164, B170, B194, B201, B203, B219, B227, B247, B248;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      104: goto B104;
      110: goto B110;
      116: goto B116;
      119: goto B119;
      121: goto B121;
      144: goto B144;
      145: goto B145;
      150: goto B150;
      157: goto B157;
      163: goto B163;
      164: goto B164;
      170: goto B170;
      194: goto B194;
      201: goto B201;
      203: goto B203;
      219: goto B219;
      227: goto B227;
      247: goto B247;
      248: goto B248;
    else D.Trap('invalid continuation') end;
  B104:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(119); goto B119 end end else begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(119); goto B119 end end else begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Argument();
    if v1=0 then begin D.Step(150); goto B150 end else begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (1879048192);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(24)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Global(14)];
    D.ResultWord(v8);
    PC := 144;
    D.Invoke(D.Target(2),12);
    Exit;
  B144:
    PC := 145;
    D.Enter(1,D.Frame^);
    Exit;
  B145:
    v1 := -(1);
    D.Words[D.Global(25)] := v1;
    D.ReturnFrame();
    Exit;
  B150:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(164); goto B164 end else begin D.Step(157); goto B157 end;
  B157:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(164); goto B164 end else begin D.Step(163); goto B163 end;
  B163:
    D.ReturnFrame();
    Exit;
  B164:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(203); goto B203 end else begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(21)];
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ForwardWords(v1,v5,128);
    v6 := D.Global(19);
    Inc(D.Words[D.Check(v6)],128);
    v7 := D.Global(20);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Global(20)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(219); goto B219 end else begin D.Step(194); goto B194 end;
  B194:
    D.Words[D.Global(18)] := 1;
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 201;
    D.Invoke(D.Target(2),12);
    Exit;
  B201:
    begin D.Step(219); goto B219 end;
  B203:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(21)];
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ForwardWords(v1,v5,128);
    v6 := D.Global(22);
    Inc(D.Words[D.Check(v6)],128);
    begin D.Step(219); goto B219 end;
  B219:
    v1 := D.Global(23);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(23)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(248); goto B248 end else begin D.Step(227); goto B227 end;
  B227:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (1879048192);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(24)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v6)+0)] := v7;
    PC := 247;
    D.Enter(1,D.Frame^);
    Exit;
  B247:
    D.ReturnFrame();
    Exit;
  B248:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := KronosDivide(v2,7,kdMod);
    D.Words[D.Global(21)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    begin D.Step(150); goto B150 end;
  end;
  procedure Routine3;
  label B262, B282, B283, B285, B291, B316, B320, B325;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      262: goto B262;
      282: goto B282;
      283: goto B283;
      285: goto B285;
      291: goto B291;
      316: goto B316;
      320: goto B320;
      325: goto B325;
    else D.Trap('invalid continuation') end;
  B262:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(24)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and (251658240);
    v6 := Ord(v5 = 67108864);
    if v6=0 then begin D.Step(285); goto B285 end else begin D.Step(282); goto B282 end;
  B282:
    PC := 283;
    D.Enter(2,D.Frame^);
    Exit;
  B283:
    begin D.Step(320); goto B320 end;
  B285:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(320); goto B320 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (1879048192);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(24)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Global(14)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := Ord(v9 <> 2147483520);
    if v10=0 then begin D.Step(320); goto B320 end else begin D.Step(316); goto B316 end;
  B316:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 320;
    D.Invoke(D.Target(2),12);
    Exit;
  B320:
    v1 := D.Global(17);
    v2 := D.Global(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 325;
    D.TransferProcess();
    Exit;
  B325:
    begin D.Step(262); goto B262 end;
  end;
  procedure Routine4;
  label B327, B344, B350, B362, B367, B371, B381, B388, B393, B397, B418, B421, B423, B429, B441, B446, B456, B469;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      327: goto B327;
      344: goto B344;
      350: goto B350;
      362: goto B362;
      367: goto B367;
      371: goto B371;
      381: goto B381;
      388: goto B388;
      393: goto B393;
      397: goto B397;
      418: goto B418;
      421: goto B421;
      423: goto B423;
      429: goto B429;
      441: goto B441;
      446: goto B446;
      456: goto B456;
      469: goto B469;
    else D.Trap('invalid continuation') end;
  B327:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Mask^;
    v6 := v5 and not (3);
    D.Mask^ := v6;
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(344); goto B344 end else begin D.Step(350); goto B350 end;
  B350:
    D.Words[D.Global(18)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(14)];
    D.ResultWord(200);
    D.ResultWord(v3);
    PC := 362;
    D.Invoke(D.Target(2),16);
    Exit;
  B362:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(18)];
    if v2=0 then begin D.Step(371); goto B371 end else begin D.Step(367); goto B367 end;
  B367:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B371:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(397); goto B397 end else begin D.Step(381); goto B381 end;
  B381:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (128);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(397); goto B397 end else begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(397); goto B397 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B397:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(24)] := v2;
    v3 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v4)+2)] := 1;
    v5 := -(1);
    D.Words[D.Global(25)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 < 0);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(421); goto B421 end end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Argument();
    if v1=0 then begin D.Step(429); goto B429 end else begin D.Step(423); goto B423 end;
  B423:
    D.ResultWord(-2147483135);
    D.ReturnFrame();
    Exit;
  B429:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := -2147483647;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(456); goto B456 end else begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>12) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := v1 or (v4);
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 > 12);
    if v6=0 then begin D.Step(441); goto B441 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B471;
  var v1: LongInt;
  begin
    case PC of
      471: goto B471;
    else D.Trap('invalid continuation') end;
  B471:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B473, B503, B526, B530, B532, B553, B575, B578, B586, B607, B623, B637, B656, B667, B675, B692;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      473: goto B473;
      503: goto B503;
      526: goto B526;
      530: goto B530;
      532: goto B532;
      553: goto B553;
      575: goto B575;
      578: goto B578;
      586: goto B586;
      607: goto B607;
      623: goto B623;
      637: goto B637;
      656: goto B656;
      667: goto B667;
      675: goto B675;
      692: goto B692;
    else D.Trap('invalid continuation') end;
  B473:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if (v5<0) or (v5>1) then D.Trap('range');
    v6 := D.Check(Int64(v3)+Int64(v5)*3);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Global(19)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+6)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 16;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.Words[D.Check(D.Frame^+7)] := v13;
    begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := SarLongInt(v1,4 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdMod);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v6,v8,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := v10 and (15);
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := Ord(v12 <= v13);
    if v14=0 then begin D.Step(530); goto B530 end else begin D.Step(526); goto B526 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(532); goto B532 end;
  B530:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(532); goto B532 end;
  B532:
    D.Words[D.Global(21)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(23)] := v2;
    v3 := D.Words[D.Global(28)];
    D.Words[D.Global(22)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v6 < 16);
    if v7=0 then begin D.Step(586); goto B586 end else begin D.Step(553); goto B553 end;
  B553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(25)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Global(26)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(16) - (v6));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Global(27)] := v9;
    v10 := Ord(v9 > 8);
    if v10=0 then begin D.Step(578); goto B578 end else begin D.Step(575); goto B575 end;
  B575:
    D.Words[D.Global(27)] := 8;
    begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Global(23);
    v2 := D.Words[D.Global(27)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := v4 and (7);
    v6 := LongInt(Cardinal(v5) shl (16 and 31));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(Int64(v3)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := Ord(v9 > 7);
    if v10=0 then begin D.Step(623); goto B623 end else begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+0)] := 983040;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+0)] := 983040;
    begin D.Step(637); goto B637 end;
  B623:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+0)] := 987135;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+0)] := 987135;
    begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := -201326592 or (v3);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(RolDWord(Cardinal(v5),8 and 31));
    v7 := v4 or (v6);
    v8 := D.Words[D.Global(23)];
    v9 := v7 or (v8);
    D.ResultWord(v9);
    PC := 656;
    D.Enter(4,D.Frame^);
    Exit;
  B656:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v3 or (v4);
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Words[D.Global(20)];
    if v6=0 then begin D.Step(675); goto B675 end else begin D.Step(667); goto B667 end;
  B667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 or (163);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.ReturnFrame();
    Exit;
  B675:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Check(D.Frame^+10);
    v7 := D.Words[D.Check(D.Frame^+8)];
    Dec(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(503); goto B503 end else begin D.Step(692); goto B692 end;
  B692:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B693, B725, B748, B752, B754, B777, B793, B807, B832, B852, B853;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      693: goto B693;
      725: goto B725;
      748: goto B748;
      752: goto B752;
      754: goto B754;
      777: goto B777;
      793: goto B793;
      807: goto B807;
      832: goto B832;
      852: goto B852;
      853: goto B853;
    else D.Trap('invalid continuation') end;
  B693:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if (v5<0) or (v5>1) then D.Trap('range');
    v6 := D.Check(Int64(v3)+Int64(v5)*3);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Global(19)] := v8;
    D.Words[D.Global(20)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+6)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 7;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.Words[D.Check(D.Frame^+7)] := v13;
    begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := SarLongInt(v1,4 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdMod);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v6,v8,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := v10 and (15);
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := Ord(v12 <= v13);
    if v14=0 then begin D.Step(752); goto B752 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(754); goto B754 end;
  B752:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := v6 and (7);
    v8 := LongInt(Cardinal(v7) shl (16 and 31));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(Int64(v5)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := Ord(v11 > 7);
    if v12=0 then begin D.Step(793); goto B793 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+0)] := 983040;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+0)] := 983040;
    begin D.Step(807); goto B807 end;
  B793:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+0)] := 987135;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+0)] := 987135;
    begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Cardinal(v3) shl (7 and 31));
    D.ForwardWords(v1,v2,v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(RolDWord(Cardinal(v6),16 and 31));
    v8 := -184549376 or (v7);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(RolDWord(Cardinal(v9),8 and 31));
    v11 := v8 or (v10);
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := v11 or (v12);
    D.ResultWord(v13);
    PC := 832;
    D.Enter(4,D.Frame^);
    Exit;
  B832:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v3 or (v4);
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Check(D.Frame^+10);
    v7 := D.Words[D.Check(D.Frame^+8)];
    Dec(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (6));
    v10 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v9)],v10);
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(853); goto B853 end else begin D.Step(852); goto B852 end;
  B852:
    D.ReturnFrame();
    Exit;
  B853:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(19);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Cardinal(v4) shl (7 and 31));
    Inc(D.Words[D.Check(v3)],v5);
    begin D.Step(725); goto B725 end;
  end;
  procedure Routine8;
  label B865, B878, B881, B882, B936, B952, B966, B980;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      865: goto B865;
      878: goto B878;
      881: goto B881;
      882: goto B882;
      936: goto B936;
      952: goto B952;
      966: goto B966;
      980: goto B980;
    else D.Trap('invalid continuation') end;
  B865:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := -(1);
    D.Words[D.Global(25)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(882); goto B882 end else begin D.Step(878); goto B878 end;
  B878:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 881;
    D.Enter(5,D.Frame^);
    Exit;
  B881:
    D.ReturnFrame();
    Exit;
  B882:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(Int64(v5)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := SarLongInt(v11,4 and 31);
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v12,v14,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v16,v18,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v19;
    v20 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v20)+0)] := 0;
    v21 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v21)+0)] := 0;
    D.Words[D.Global(20)] := 0;
    v22 := D.Words[D.Global(8)];
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := v23 and (7);
    v25 := LongInt(Cardinal(v24) shl (16 and 31));
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := LongInt(Int64(v25) + (v26));
    D.Words[D.Check(Int64(v22)+0)] := v27;
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := Ord(v28 > 7);
    if v29=0 then begin D.Step(952); goto B952 end else begin D.Step(936); goto B936 end;
  B936:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+0)] := 983040;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+0)] := 983040;
    begin D.Step(966); goto B966 end;
  B952:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+0)] := 987135;
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+0)] := 987135;
    begin D.Step(966); goto B966 end;
  B966:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(RolDWord(Cardinal(v3),16 and 31));
    v5 := -100663296 or (v4);
    D.ResultWord(v5);
    PC := 980;
    D.Enter(4,D.Frame^);
    Exit;
  B980:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B983, B996, B1000, B1003;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      983: goto B983;
      996: goto B996;
      1000: goto B1000;
      1003: goto B1003;
    else D.Trap('invalid continuation') end;
  B983:
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1003); goto B1003 end else begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1000;
    D.Invoke(D.Target(2),15);
    Exit;
  B1000:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(1003); goto B1003 end;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1006, B1019, B1024, B1044, B1051, B1064, B1082, B1084, B1092, B1094, B1096, B1097, B1098, B1104, B1107;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1006: goto B1006;
      1019: goto B1019;
      1024: goto B1024;
      1044: goto B1044;
      1051: goto B1051;
      1064: goto B1064;
      1082: goto B1082;
      1084: goto B1084;
      1092: goto B1092;
      1094: goto B1094;
      1096: goto B1096;
      1097: goto B1097;
      1098: goto B1098;
      1104: goto B1104;
      1107: goto B1107;
    else D.Trap('invalid continuation') end;
  B1006:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1019); goto B1019 end;
  B1019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if (v5<0) or (v5>1) then D.Trap('range');
    v6 := D.Check(Int64(v3)+Int64(v5)*3);
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.Check(Int64(v1)+3)] := v8;
    v9 := D.Words[D.Global(25)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v9 = v11);
    if v12=0 then begin D.Step(1082); goto B1082 end else begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(26)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1082); goto B1082 end else begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(26)];
    v7 := D.Words[D.Global(27)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := Ord(v5 <= v8);
    if v9=0 then begin D.Step(1082); goto B1082 end else begin D.Step(1064); goto B1064 end;
  B1064:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(28)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Global(26)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Cardinal(v7) shl (7 and 31));
    v9 := LongInt(Int64(v3) + (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(Cardinal(v11) shl (7 and 31));
    D.ForwardWords(v2,v9,v12);
    D.ReturnFrame();
    Exit;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1084;
    D.Enter(6,D.Frame^);
    Exit;
  B1084:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1094); goto B1094 end end else begin D.Step(1092); goto B1092 end;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1094); goto B1094 end;
  B1094:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1097); goto B1097 end else begin D.Step(1096); goto B1096 end;
  B1096:
    D.ReturnFrame();
    Exit;
  B1097:
    PC := 1098;
    D.Enter(9,D.Frame^);
    Exit;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1107;
    D.Enter(5,D.Frame^);
    Exit;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    begin D.Step(1082); goto B1082 end;
  end;
  procedure Routine11;
  label B1115, B1128, B1133, B1153, B1163, B1173, B1177, B1179, B1187, B1189, B1191, B1192, B1198, B1201;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1115: goto B1115;
      1128: goto B1128;
      1133: goto B1133;
      1153: goto B1153;
      1163: goto B1163;
      1173: goto B1173;
      1177: goto B1177;
      1179: goto B1179;
      1187: goto B1187;
      1189: goto B1189;
      1191: goto B1191;
      1192: goto B1192;
      1198: goto B1198;
      1201: goto B1201;
    else D.Trap('invalid continuation') end;
  B1115:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(1133); goto B1133 end else begin D.Step(1128); goto B1128 end;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if (v5<0) or (v5>1) then D.Trap('range');
    v6 := D.Check(Int64(v3)+Int64(v5)*3);
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.Check(Int64(v1)+3)] := v8;
    v9 := D.Words[D.Global(25)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := Ord(v9 = v11);
    if v12=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1153); goto B1153 end;
  B1153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(26)];
    v4 := D.Words[D.Global(27)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 < v5);
    if v6=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(26)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := -(1);
    D.Words[D.Global(25)] := v1;
    begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1179;
    D.Enter(7,D.Frame^);
    Exit;
  B1179:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1189); goto B1189 end end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1189); goto B1189 end;
  B1189:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1191); goto B1191 end;
  B1191:
    D.ReturnFrame();
    Exit;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1198); goto B1198 end;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1201;
    D.Enter(5,D.Frame^);
    Exit;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    begin D.Step(1177); goto B1177 end;
  end;
  procedure Routine12;
  label B1209, B1231;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1209: goto B1209;
      1231: goto B1231;
    else D.Trap('invalid continuation') end;
  B1209:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    if (v6<0) or (v6>1) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v6)*3);
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v3) + (v8));
    D.Words[D.Check(Int64(v2)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+6)] := 1;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    PC := 1231;
    D.Enter(6,D.Frame^);
    Exit;
  B1231:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1232, B1262;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1232: goto B1232;
      1262: goto B1262;
    else D.Trap('invalid continuation') end;
  B1232:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*3);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) * (v12));
    v14 := LongInt(Cardinal(v13) shl (4 and 31));
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Check(Int64(v8)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+6)] := 1;
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    PC := 1262;
    D.Enter(6,D.Frame^);
    Exit;
  B1262:
    D.Words[D.Global(12)] := 1;
    v1 := -(1);
    D.Words[D.Global(25)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1269;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      1269: goto B1269;
    else D.Trap('invalid continuation') end;
  B1269:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*3);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+3)] := 21;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := 9;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+6)] := 512;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+9)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+10)] := 15;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    D.Words[D.Check(Int64(v14)+11)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    D.Words[D.Check(Int64(v17)+8)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v20)+12)] := 0;
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+13)] := 0;
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Words[D.Check(D.Frame^+5)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    v27 := LongInt(Int64(v24) * (v26));
    v28 := LongInt(Cardinal(v27) shl (4 and 31));
    v29 := D.Words[D.Check(D.Frame^+5)];
    v30 := D.Words[D.Check(Int64(v29)+2)];
    v31 := LongInt(Int64(v28) - (v30));
    D.Words[D.Check(Int64(v22)+4)] := v31;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1329;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1329: goto B1329;
    else D.Trap('invalid continuation') end;
  B1329:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*3);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+11)];
    D.Words[D.Check(Int64(v11)+2)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1353, B1372, B1376, B1377, B1379, B1383, B1384, B1392, B1400, B1406, B1408, B1409, B1415, B1443;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1353: goto B1353;
      1372: goto B1372;
      1376: goto B1376;
      1377: goto B1377;
      1379: goto B1379;
      1383: goto B1383;
      1384: goto B1384;
      1392: goto B1392;
      1400: goto B1400;
      1406: goto B1406;
      1408: goto B1408;
      1409: goto B1409;
      1415: goto B1415;
      1443: goto B1443;
    else D.Trap('invalid continuation') end;
  B1353:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+6)] := 1;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    PC := 1372;
    D.Enter(6,D.Frame^);
    Exit;
  B1372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1376); goto B1376 end;
  B1376:
    PC := 1377;
    D.Enter(9,D.Frame^);
    Exit;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1379;
    D.Enter(6,D.Frame^);
    Exit;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1384); goto B1384 end else begin D.Step(1383); goto B1383 end;
  B1383:
    D.ReturnFrame();
    Exit;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,8)];
    v3 := Ord(v2 <> 88);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1406); goto B1406 end end else begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,9)];
    v3 := Ord(v2 <> 68);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1406); goto B1406 end end else begin D.Step(1400); goto B1400 end;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,10)];
    v3 := Ord(v2 <> 48);
    D.ResultWord(v3);
    begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1408); goto B1408 end;
  B1408:
    D.ReturnFrame();
    Exit;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 1415;
    D.Enter(14,D.Frame^);
    Exit;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Bytes[D.ByteIndex(v3,12)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Bytes[D.ByteIndex(v5,13)];
    v7 := LongInt(Cardinal(v6) shl (8 and 31));
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(Int64(v2)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Bytes[D.ByteIndex(v10,16)];
    D.Words[D.Check(Int64(v9)+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Bytes[D.ByteIndex(v13,18)];
    D.Words[D.Check(Int64(v12)+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v15);
    PC := 1443;
    D.Enter(15,D.Frame^);
    Exit;
  B1443:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1448, B1458, B1464, B1469, B1473, B1482, B1485, B1487, B1488, B1490, B1491, B1493, B1494, B1497, B1498, B1501, B1502, B1504, B1505, B1507, B1508, B1510, B1511, B1513, B1514, B1515;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1448: goto B1448;
      1458: goto B1458;
      1464: goto B1464;
      1469: goto B1469;
      1473: goto B1473;
      1482: goto B1482;
      1485: goto B1485;
      1487: goto B1487;
      1488: goto B1488;
      1490: goto B1490;
      1491: goto B1491;
      1493: goto B1493;
      1494: goto B1494;
      1497: goto B1497;
      1498: goto B1498;
      1501: goto B1501;
      1502: goto B1502;
      1504: goto B1504;
      1505: goto B1505;
      1507: goto B1507;
      1508: goto B1508;
      1510: goto B1510;
      1511: goto B1511;
      1513: goto B1513;
      1514: goto B1514;
      1515: goto B1515;
    else D.Trap('invalid continuation') end;
  B1448:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+15;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(12)];
    if v3=0 then begin D.Step(1469); goto B1469 end else begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 10);
    if v3=0 then begin D.Step(1469); goto B1469 end else begin D.Step(1464); goto B1464 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 145;
    D.ReturnFrame();
    Exit;
  B1469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    PC := 1473;
    D.Enter(9,D.Frame^);
    Exit;
  B1473:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (3));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1514); goto B1514 end else begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1487;
    D.Enter(10,D.Frame^);
    Exit;
  B1487:
    D.ReturnFrame();
    Exit;
  B1488:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1490;
    D.Enter(11,D.Frame^);
    Exit;
  B1490:
    D.ReturnFrame();
    Exit;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1493;
    D.Enter(12,D.Frame^);
    Exit;
  B1493:
    D.ReturnFrame();
    Exit;
  B1494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1497;
    D.Enter(16,D.Frame^);
    Exit;
  B1497:
    D.ReturnFrame();
    Exit;
  B1498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1501;
    D.Enter(5,D.Frame^);
    Exit;
  B1501:
    D.ReturnFrame();
    Exit;
  B1502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1504;
    D.Enter(13,D.Frame^);
    Exit;
  B1504:
    D.ReturnFrame();
    Exit;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1507;
    D.Enter(15,D.Frame^);
    Exit;
  B1507:
    D.ReturnFrame();
    Exit;
  B1508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1510;
    D.Enter(14,D.Frame^);
    Exit;
  B1510:
    D.ReturnFrame();
    Exit;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1513;
    D.Enter(8,D.Frame^);
    Exit;
  B1513:
    D.ReturnFrame();
    Exit;
  B1514:
    v1 := D.Argument();
    begin D.Step(1515); goto B1515 end;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1520, B1527, B1535;
  var v1, v2: LongInt;
  begin
    case PC of
      1520: goto B1520;
      1527: goto B1527;
      1535: goto B1535;
    else D.Trap('invalid continuation') end;
  B1520:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1527;
    D.Invoke(D.Target(5),34);
    Exit;
  B1527:
    v1 := D.Argument();
    v2 := D.Pool()+28;
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1535;
    D.Invoke(D.Target(5),34);
    Exit;
  B1535:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1537, B1610, B1618, B1658, B1683, B1689, B1695, B1701, B1723, B1729, B1733, B1755, B1761, B1765, B1779;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1537: goto B1537;
      1610: goto B1610;
      1618: goto B1618;
      1658: goto B1658;
      1683: goto B1683;
      1689: goto B1689;
      1695: goto B1695;
      1701: goto B1701;
      1723: goto B1723;
      1729: goto B1729;
      1733: goto B1733;
      1755: goto B1755;
      1761: goto B1761;
      1765: goto B1765;
      1779: goto B1779;
    else D.Trap('invalid continuation') end;
  B1537:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(2)] := 9437184;
    D.Words[D.Global(3)] := 9438198;
    D.Words[D.Global(4)] := 9438199;
    D.Words[D.Global(6)] := 9438207;
    D.Words[D.Global(7)] := 9438207;
    D.Words[D.Global(8)] := 9438206;
    D.Words[D.Global(9)] := 9438205;
    D.Words[D.Global(5)] := 9438208;
    D.Words[D.Global(10)] := 9438203;
    D.Words[D.Global(11)] := 9438202;
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v4)+0)] := 987135;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1610); goto B1610 end;
  B1610:
    D.ResultWord(-2147483391);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1618:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := 987135;
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(22)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(26)] := v2;
    v3 := -(1);
    D.Words[D.Global(27)] := v3;
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(23)] := 0;
    D.Words[D.Global(21)] := 0;
    D.Words[D.Global(12)] := 0;
    v4 := -(1);
    D.Words[D.Global(25)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(1658); goto B1658 end;
  B1658:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1658); goto B1658 end else begin D.Step(1683); goto B1683 end;
  B1683:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1689;
    D.Invoke(D.Target(2),11);
    Exit;
  B1689:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1695;
    D.Invoke(D.Target(2),11);
    Exit;
  B1695:
    v1 := D.Token(0,18);
    D.ResultWord(v1);
    PC := 1701;
    D.Invoke(D.Target(6),6);
    Exit;
  B1701:
    v1 := D.Reserve(2);
    v2 := D.Pool()+29;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Pool()+30;
    v4 := D.Token(0,17);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(0);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 1723;
    D.Invoke(D.Target(5),33);
    Exit;
  B1723:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1733); goto B1733 end else begin D.Step(1729); goto B1729 end;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1733:
    v1 := D.Reserve(2);
    v2 := D.Pool()+31;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v3 := D.Pool()+32;
    v4 := D.Token(0,17);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(1);
    D.ResultWord(64);
    D.ResultWord(v4);
    PC := 1755;
    D.Invoke(D.Target(5),33);
    Exit;
  B1755:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1765); goto B1765 end else begin D.Step(1761); goto B1761 end;
  B1761:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1765:
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Pool()+33;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(1);
    PC := 1779;
    D.Invoke(D.Target(6),4);
    Exit;
  B1779:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1780, B1809, B1812, B1817, B1818;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1780: goto B1780;
      1809: goto B1809;
      1812: goto B1812;
      1817: goto B1817;
      1818: goto B1818;
    else D.Trap('invalid continuation') end;
  B1780:
    D.Reserve(2);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.ProcessBase^;
    D.Words[D.Global(17)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 34;
    v4 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(34)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Global(16);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    PC := 1809;
    D.Invoke(D.Target(6),8);
    Exit;
  B1809:
    PC := 1812;
    D.Invoke(D.Target(2),1);
    Exit;
  B1812:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1817;
    D.Invoke(D.Target(2),9);
    Exit;
  B1817:
    PC := 1818;
    D.Enter(3,D.Frame^);
    Exit;
  B1818:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1819, B1846, B1848;
  begin
    case PC of
      1819: goto B1819;
      1846: goto B1846;
      1848: goto B1848;
    else D.Trap('invalid continuation') end;
  B1819:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.ResultWord(820);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 1846;
    D.Enter(19,D.Frame^);
    Exit;
  B1846:
    PC := 1848;
    D.Enter(20,D.Frame^);
    Exit;
  B1848:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    84..101: Routine1;
    104..248: Routine2;
    262..325: Routine3;
    327..469: Routine4;
    471..471: Routine5;
    473..692: Routine6;
    693..853: Routine7;
    865..980: Routine8;
    983..1003: Routine9;
    1006..1107: Routine10;
    1115..1201: Routine11;
    1209..1231: Routine12;
    1232..1262: Routine13;
    1269..1269: Routine14;
    1329..1329: Routine15;
    1353..1443: Routine16;
    1448..1515: Routine17;
    1520..1535: Routine18;
    1537..1779: Routine19;
    1780..1818: Routine20;
    1819..1848: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
