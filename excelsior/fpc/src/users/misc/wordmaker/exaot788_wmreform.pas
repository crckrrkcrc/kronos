unit ExAot788_WMReform;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wordmaker/WMReform.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init788(var Image: TCodeModule);
procedure Run788(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init788(var Image: TCodeModule);
  const DataBytes: array[0..95] of Byte = (
    87,77,82,101,102,111,114,109,0,0,0,0,165,1,0,0,182,1,0,0,182,1,0,0,182,1,0,0,182,1,0,0,
    174,1,0,0,235,5,0,0,25,5,0,0,183,1,0,0,60,0,0,0,77,0,0,0,142,0,0,0,76,1,0,0,
    164,0,0,0,247,0,0,0,140,1,0,0,124,4,0,0,198,3,0,0,83,3,0,0,23,3,0,0,60,4,0,0);

  begin with Image do begin
    Name := 'WMReform'; Path := Name+'.pas';
    Pool := 9; Procs := 15; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 872;
    Imports[1].Target := 847;
    Imports[2].Target := 783;
    Imports[3].Target := 785;
    Imports[4].Target := 781;
  end end;

procedure Run788(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B60, B66, B76;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      60: goto B60;
      66: goto B66;
      76: goto B76;
    else D.Trap('invalid continuation') end;
  B60:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    if v3=0 then begin D.ResultWord(0); begin D.Step(76); goto B76 end end else begin D.Step(66); goto B66 end;
  B66:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 6);
    D.ResultWord(v4);
    begin D.Step(76); goto B76 end;
  B76:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B77, B82, B89, B95, B101, B107, B113, B119, B125, B131, B137, B141;
  var v1, v2: LongInt;
  begin
    case PC of
      77: goto B77;
      82: goto B82;
      89: goto B89;
      95: goto B95;
      101: goto B101;
      107: goto B107;
      113: goto B113;
      119: goto B119;
      125: goto B125;
      131: goto B131;
      137: goto B137;
      141: goto B141;
    else D.Trap('invalid continuation') end;
  B77:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 82;
    D.Invoke(D.Target(5),2);
    Exit;
  B82:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 65);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(141); goto B141 end end else begin D.Step(89); goto B89 end;
  B89:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 69);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(141); goto B141 end end else begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 73);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(141); goto B141 end end else begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 79);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(141); goto B141 end end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 85);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(141); goto B141 end end else begin D.Step(113); goto B113 end;
  B113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 245);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(141); goto B141 end end else begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 249);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(141); goto B141 end end else begin D.Step(125); goto B125 end;
  B125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 225);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(141); goto B141 end end else begin D.Step(131); goto B131 end;
  B131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 239);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(141); goto B141 end end else begin D.Step(137); goto B137 end;
  B137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 233);
    D.ResultWord(v2);
    begin D.Step(141); goto B141 end;
  B141:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B142, B147, B150, B153, B159, B163;
  var v1, v2: LongInt;
  begin
    case PC of
      142: goto B142;
      147: goto B147;
      150: goto B150;
      153: goto B153;
      159: goto B159;
      163: goto B163;
    else D.Trap('invalid continuation') end;
  B142:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 147;
    D.Invoke(D.Target(5),2);
    Exit;
  B147:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 150;
    D.Enter(4,D.Frame^);
    Exit;
  B150:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(163); goto B163 end end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 66);
    if v2=0 then begin D.ResultWord(0); begin D.Step(163); goto B163 end end else begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(163); goto B163 end;
  B163:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B164, B170, B182, B188, B195, B198, B203, B210, B219, B221, B225, B228, B234, B235, B237, B243;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      164: goto B164;
      170: goto B170;
      182: goto B182;
      188: goto B188;
      195: goto B195;
      198: goto B198;
      203: goto B203;
      210: goto B210;
      219: goto B219;
      221: goto B221;
      225: goto B225;
      228: goto B228;
      234: goto B234;
      235: goto B235;
      237: goto B237;
      243: goto B243;
    else D.Trap('invalid continuation') end;
  B164:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if (v1<1) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v2)],2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(203); goto B203 end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 195;
    D.Enter(5,D.Frame^);
    Exit;
  B195:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(203); goto B203 end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(182); goto B182 end;
  B203:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(225); goto B225 end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.ResultWord(v4);
    PC := 219;
    D.Enter(4,D.Frame^);
    Exit;
  B219:
    v1 := D.Argument();
    if v1=0 then begin D.Step(225); goto B225 end else begin D.Step(221); goto B221 end;
  B221:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(228); goto B228 end;
  B225:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(235); goto B235 end end else begin D.Step(234); goto B234 end;
  B234:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Argument();
    if v1=0 then begin D.Step(182); goto B182 end else begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(170); goto B170 end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B247, B259, B263, B267, B272, B278, B289, B296, B304, B310, B315, B317, B322, B326;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      247: goto B247;
      259: goto B259;
      263: goto B263;
      267: goto B267;
      272: goto B272;
      278: goto B278;
      289: goto B289;
      296: goto B296;
      304: goto B304;
      310: goto B310;
      315: goto B315;
      317: goto B317;
      322: goto B322;
      326: goto B326;
    else D.Trap('invalid continuation') end;
  B247:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,1)];
    v5 := Ord(v4 = 31);
    if v5=0 then begin D.Step(263); goto B263 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B263:
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(304); goto B304 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 31);
    if v4=0 then begin D.Step(304); goto B304 end else begin D.Step(289); goto B289 end;
  B289:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(304); goto B304 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(272); goto B272 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(315); goto B315 end end else begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Argument();
    if v1=0 then begin D.Step(267); goto B267 end else begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(326); goto B326 end else begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B332, B342, B346, B350, B354, B361, B376, B379, B382, B383, B388, B391, B392;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      332: goto B332;
      342: goto B342;
      346: goto B346;
      350: goto B350;
      354: goto B354;
      361: goto B361;
      376: goto B376;
      379: goto B379;
      382: goto B382;
      383: goto B383;
      388: goto B388;
      391: goto B391;
      392: goto B392;
    else D.Trap('invalid continuation') end;
  B332:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 < 8);
    if v5=0 then begin D.Step(346); goto B346 end else begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B346:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(376); goto B376 end else begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(376); goto B376 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(350); goto B350 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(383); goto B383 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 382;
    D.Enter(8,D.Frame^);
    Exit;
  B382:
    D.ReturnFrame();
    Exit;
  B383:
    v1 := D.ExternalWord(D.Target(1),22);
    if v1=0 then begin D.Step(392); goto B392 end else begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 391;
    D.Enter(7,D.Frame^);
    Exit;
  B391:
    D.ReturnFrame();
    Exit;
  B392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B396, B410, B418, B421, B427, B430, B434, B436, B438;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      396: goto B396;
      410: goto B410;
      418: goto B418;
      421: goto B421;
      427: goto B427;
      430: goto B430;
      434: goto B434;
      436: goto B436;
      438: goto B438;
    else D.Trap('invalid continuation') end;
  B396:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 < 32);
    if v5=0 then begin D.Step(436); goto B436 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (8));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(434); goto B434 end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B421:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(438); goto B438 end else begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B434:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(438); goto B438 end;
  B438:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B439, B451, B463, B471, B486, B497, B510, B525, B535, B539, B544, B546, B558, B604, B640, B676, B686, B693, B705, B727, B741, B774;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      439: goto B439;
      451: goto B451;
      463: goto B463;
      471: goto B471;
      486: goto B486;
      497: goto B497;
      510: goto B510;
      525: goto B525;
      535: goto B535;
      539: goto B539;
      544: goto B544;
      546: goto B546;
      558: goto B558;
      604: goto B604;
      640: goto B640;
      676: goto B676;
      686: goto B686;
      693: goto B693;
      705: goto B705;
      727: goto B727;
      741: goto B741;
      774: goto B774;
    else D.Trap('invalid continuation') end;
  B439:
    D.Reserve(14);
    v1 := D.Reserve(128);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalWord(D.Target(1),25);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(463); goto B463 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),13);
    D.ForwardWords(v2,v3,64);
    D.ReturnFrame();
    Exit;
  B463:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.ExternalWord(D.Target(1),13);
    D.ResultWord(v1);
    PC := 471;
    D.Invoke(D.Target(2),8);
    Exit;
  B471:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(1),13);
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(535); goto B535 end else begin D.Step(486); goto B486 end;
  B486:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 497;
    D.Enter(9,D.Frame^);
    Exit;
  B497:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(525); goto B525 end else begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>255) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := v5;
    begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(486); goto B486 end else begin D.Step(535); goto B535 end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(544); goto B544 end end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),26);
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Argument();
    if v1=0 then begin D.Step(558); goto B558 end else begin D.Step(546); goto B546 end;
  B546:
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),13);
    D.ForwardWords(v2,v3,64);
    D.ReturnFrame();
    Exit;
  B558:
    v1 := D.ExternalWord(D.Target(1),26);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    if (v4<0) or (v4>254) then D.Trap('range');
    D.Words[D.Check(D.Frame^+11)] := v4;
    if (v4<0) or (v4>254) then D.Trap('range');
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v4,v5,kdMod);
    if (v6<0) or (v6>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v7,v8,kdDiv);
    v10 := LongInt(Int64(v9) + (1));
    if (v10<0) or (v10>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v10;
    D.Words[D.Check(D.Frame^+13)] := 1;
    D.Words[D.Check(D.Frame^+14)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+16)] := 1;
    v11 := Ord(1 >= 1);
    if v11=0 then begin D.Step(741); goto B741 end else begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.ExternalWord(D.Target(1),13);
    D.Words[D.Check(Int64(v1)+2)] := v9;
    D.Words[D.Check(Int64(v1)+1)] := 255;
    v10 := D.ExternalWord(D.Target(1),17);
    v11 := LongInt(Int64(v10) + (2));
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v11);
    D.ResultWord(255);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 640;
    D.Invoke(D.Target(1),16);
    Exit;
  B640:
    D.Release(3);
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    Inc(D.Words[D.Check(v1)],v8);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) - (1));
    if (v11<0) or (v11>127) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v11))];
    v13 := LongInt(Int64(v12) + (1));
    if (v13<0) or (v13>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+13)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := Ord(v14 > 0);
    if v15=0 then begin D.Step(686); goto B686 end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if (v1<0) or (v1>254) then D.Trap('range');
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(693); goto B693 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    if (v2<0) or (v2>254) then D.Trap('range');
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(727); goto B727 end else begin D.Step(705); goto B705 end;
  B705:
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(705); goto B705 end else begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(604); goto B604 end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Reserve(3);
    v2 := D.ExternalWord(D.Target(1),13);
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.ExternalWord(D.Target(1),13);
    D.Words[D.Check(Int64(v1)+2)] := v7;
    D.Words[D.Check(Int64(v1)+1)] := 255;
    v8 := D.ExternalWord(D.Target(1),17);
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v9);
    D.ResultWord(255);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 774;
    D.Invoke(D.Target(1),16);
    Exit;
  B774:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),13);
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Bytes[D.ByteIndex(v2,0)] := Byte(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B791, B806, B812, B815, B817, B822, B824, B832, B835, B839, B849;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      791: goto B791;
      806: goto B806;
      812: goto B812;
      815: goto B815;
      817: goto B817;
      822: goto B822;
      824: goto B824;
      832: goto B832;
      835: goto B835;
      839: goto B839;
      849: goto B849;
    else D.Trap('invalid continuation') end;
  B791:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(1),5);
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(849); goto B849 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Global(2);
    Dec(D.Words[D.Check(v1)],1);
    PC := 812;
    D.Invoke(D.Target(1),19);
    Exit;
  B812:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(817); goto B817 end else begin D.Step(815); goto B815 end;
  B815:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B817:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    if v5=0 then begin D.Step(824); goto B824 end else begin D.Step(822); goto B822 end;
  B822:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B824:
    v1 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 832;
    D.Enter(3,D.Frame^);
    Exit;
  B832:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(839); goto B839 end else begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(v3)];
    D.Words[D.Check(Int64(v4)+4)] := 1;
    begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B849:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B851, B856, B859, B861, B875, B877, B890, B892, B908, B909, B912, B914, B925, B939, B941, B951, B962, B964;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      851: goto B851;
      856: goto B856;
      859: goto B859;
      861: goto B861;
      875: goto B875;
      877: goto B877;
      890: goto B890;
      892: goto B892;
      908: goto B908;
      909: goto B909;
      912: goto B912;
      914: goto B914;
      925: goto B925;
      939: goto B939;
      941: goto B941;
      951: goto B951;
      962: goto B962;
      964: goto B964;
    else D.Trap('invalid continuation') end;
  B851:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 856;
    D.Enter(13,D.Frame^);
    Exit;
  B856:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(861); goto B861 end else begin D.Step(859); goto B859 end;
  B859:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B861:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v5);
    PC := 875;
    D.Invoke(D.Target(2),10);
    Exit;
  B875:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(890); goto B890 end end else begin D.Step(877); goto B877 end;
  B877:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    v6 := Ord(v5 = 6);
    D.ResultWord(v6);
    begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Argument();
    if v1=0 then begin D.Step(914); goto B914 end else begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.ExternalWord(D.Target(1),5);
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    v8 := Ord(v4 >= v7);
    if v8=0 then begin D.Step(861); goto B861 end else begin D.Step(908); goto B908 end;
  B908:
    PC := 909;
    D.Enter(13,D.Frame^);
    Exit;
  B909:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(861); goto B861 end else begin D.Step(912); goto B912 end;
  B912:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(925); goto B925 end;
  B925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.ResultWord(v6);
    PC := 939;
    D.Invoke(D.Target(2),10);
    Exit;
  B939:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(962); goto B962 end end else begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v2 > v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(962); goto B962 end end else begin D.Step(951); goto B951 end;
  B951:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    v6 := Ord(v5 = 6);
    D.ResultWord(v6);
    begin D.Step(962); goto B962 end;
  B962:
    v1 := D.Argument();
    if v1=0 then begin D.Step(925); goto B925 end else begin D.Step(964); goto B964 end;
  B964:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B966, B975, B977, B979, B989, B992, B1006, B1037, B1069, B1072, B1074;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      966: goto B966;
      975: goto B975;
      977: goto B977;
      979: goto B979;
      989: goto B989;
      992: goto B992;
      1006: goto B1006;
      1037: goto B1037;
      1069: goto B1069;
      1072: goto B1072;
      1074: goto B1074;
    else D.Trap('invalid continuation') end;
  B966:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(977); goto B977 end else begin D.Step(975); goto B975 end;
  B975:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B977:
    D.Words[D.Check(D.Frame^+5)] := 2;
    begin D.Step(979); goto B979 end;
  B979:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 989;
    D.Enter(12,D.Frame^);
    Exit;
  B989:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1006); goto B1006 end else begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Bytes[D.ByteIndex(v3,0)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Bytes[D.ByteIndex(v8,0)];
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B1006:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v2) - (v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.ExternalWord(D.Target(1),5);
    v8 := LongInt(Int64(v7) + (2));
    D.Words[D.Check(Int64(v1)+2)] := v8;
    D.Words[D.Check(Int64(v1)+1)] := 255;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(v12)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ResultWord(255);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 1037;
    D.Invoke(D.Target(1),16);
    Exit;
  B1037:
    D.Release(3);
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v2) - (v5));
    Inc(D.Words[D.Check(v1)],v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>255) then D.Trap('range');
    D.Words[D.Check(Int64(v8)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) - (1));
    if (v14<0) or (v14>255) then D.Trap('range');
    v15 := D.Bytes[D.ByteIndex(v12,v14)];
    v16 := Ord(v15 <> 45);
    if v16<>0 then begin D.ResultWord(1); begin D.Step(1072); goto B1072 end end else begin D.Step(1069); goto B1069 end;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 3);
    D.ResultWord(v2);
    begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Argument();
    if v1=0 then begin D.Step(979); goto B979 end else begin D.Step(1074); goto B1074 end;
  B1074:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Bytes[D.ByteIndex(v3,0)] := Byte(v5);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1084, B1112, B1124;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1084: goto B1084;
      1112: goto B1112;
      1124: goto B1124;
    else D.Trap('invalid continuation') end;
  B1084:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(3);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(Int64(v2)+2)] := v6;
    D.Words[D.Check(Int64(v2)+1)] := 255;
    v7 := D.ExternalWord(D.Target(1),13);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.ResultWord(v7);
    D.ResultWord(255);
    D.ResultWord(1);
    D.ResultWord(v10);
    PC := 1112;
    D.Invoke(D.Target(1),16);
    Exit;
  B1112:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 1124;
    D.Invoke(D.Target(1),14);
    Exit;
  B1124:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.ExternalWord(D.Target(1),13);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if (v8<0) or (v8>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v8)] := Byte(32);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    v11 := LongInt(Int64(v10) + (6));
    Inc(D.Words[D.Check(v11)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1148, B1162, B1181, B1182, B1185, B1193, B1198, B1199, B1201, B1218, B1230, B1235, B1258, B1262, B1292, B1294;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1148: goto B1148;
      1162: goto B1162;
      1181: goto B1181;
      1182: goto B1182;
      1185: goto B1185;
      1193: goto B1193;
      1198: goto B1198;
      1199: goto B1199;
      1201: goto B1201;
      1218: goto B1218;
      1230: goto B1230;
      1235: goto B1235;
      1258: goto B1258;
      1262: goto B1262;
      1292: goto B1292;
      1294: goto B1294;
    else D.Trap('invalid continuation') end;
  B1148:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1162); goto B1162 end;
  B1162:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1162); goto B1162 end else begin D.Step(1181); goto B1181 end;
  B1181:
    PC := 1182;
    D.Enter(11,D.Frame^);
    Exit;
  B1182:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1193); goto B1193 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.ExternalWord(D.Target(1),13);
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1193:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v3);
    PC := 1198;
    D.Enter(14,D.Frame^);
    Exit;
  B1198:
    PC := 1199;
    D.Enter(11,D.Frame^);
    Exit;
  B1199:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1294); goto B1294 end else begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.ExternalWord(D.Target(1),26);
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := Ord(v8 > 1);
    if v9=0 then begin D.Step(1193); goto B1193 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.ExternalWord(D.Target(1),26);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Check(D.Frame^+4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1230;
    D.Enter(6,D.Frame^);
    Exit;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1258); goto B1258 end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(6);
    v5 := D.ExternalWord(D.Target(1),13);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v7) - (1));
    D.Bytes[D.ByteIndex(v5,0)] := Byte(v8);
    begin D.Step(1292); goto B1292 end;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 1262;
    D.Enter(14,D.Frame^);
    Exit;
  B1262:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v4)] := Byte(45);
    v5 := D.ExternalWord(D.Target(1),13);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if (v7<0) or (v7>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v7)] := Byte(6);
    v8 := D.ExternalWord(D.Target(1),13);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Bytes[D.ByteIndex(v8,0)] := Byte(v10);
    begin D.Step(1292); goto B1292 end;
  B1292:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1294:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) - (2));
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v4);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1305, B1314, B1320, B1337, B1339, B1345, B1348, B1352, B1355, B1358, B1369, B1379, B1385, B1389, B1392, B1395, B1397, B1401, B1407, B1408, B1412, B1413, B1416, B1419, B1426, B1428, B1431, B1440, B1454, B1457, B1460, B1465, B1469, B1471, B1476, B1481, B1485, B1488, B1503, B1506, B1510;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1305: goto B1305;
      1314: goto B1314;
      1320: goto B1320;
      1337: goto B1337;
      1339: goto B1339;
      1345: goto B1345;
      1348: goto B1348;
      1352: goto B1352;
      1355: goto B1355;
      1358: goto B1358;
      1369: goto B1369;
      1379: goto B1379;
      1385: goto B1385;
      1389: goto B1389;
      1392: goto B1392;
      1395: goto B1395;
      1397: goto B1397;
      1401: goto B1401;
      1407: goto B1407;
      1408: goto B1408;
      1412: goto B1412;
      1413: goto B1413;
      1416: goto B1416;
      1419: goto B1419;
      1426: goto B1426;
      1428: goto B1428;
      1431: goto B1431;
      1440: goto B1440;
      1454: goto B1454;
      1457: goto B1457;
      1460: goto B1460;
      1465: goto B1465;
      1469: goto B1469;
      1471: goto B1471;
      1476: goto B1476;
      1481: goto B1481;
      1485: goto B1485;
      1488: goto B1488;
      1503: goto B1503;
      1506: goto B1506;
      1510: goto B1510;
    else D.Trap('invalid continuation') end;
  B1305:
    D.Reserve(6);
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 1314;
    D.Invoke(D.Target(1),13);
    Exit;
  B1314:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1320;
    D.Enter(3,D.Frame^);
    Exit;
  B1320:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.ExternalWord(D.Target(1),27);
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(2)] := 0;
    D.ResultWord(0);
    PC := 1337;
    D.Invoke(D.Target(1),6);
    Exit;
  B1337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1397); goto B1397 end else begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1345;
    D.Enter(3,D.Frame^);
    Exit;
  B1345:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1385); goto B1385 end else begin D.Step(1348); goto B1348 end;
  B1348:
    D.ResultWord(1);
    PC := 1352;
    D.Invoke(D.Target(1),6);
    Exit;
  B1352:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1358); goto B1358 end else begin D.Step(1355); goto B1355 end;
  B1355:
    D.Trap('TRAP 72');
    Exit;
  B1358:
    v1 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    if v3=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1369); goto B1369 end;
  B1369:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Bytes[D.ByteIndex(v2,1)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],4);
    begin D.Step(1401); goto B1401 end;
  B1385:
    D.ResultWord(1);
    PC := 1389;
    D.Invoke(D.Target(1),6);
    Exit;
  B1389:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1392); goto B1392 end;
  B1392:
    D.Trap('TRAP 72');
    Exit;
  B1395:
    begin D.Step(1401); goto B1401 end;
  B1397:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],4);
    begin D.Step(1401); goto B1401 end;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(1407); goto B1407 end;
  B1407:
    PC := 1408;
    D.Enter(10,D.Frame^);
    Exit;
  B1408:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1412); goto B1412 end;
  B1412:
    PC := 1413;
    D.Enter(2,D.Frame^);
    Exit;
  B1413:
    PC := 1416;
    D.Invoke(D.Target(1),7);
    Exit;
  B1416:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1419); goto B1419 end;
  B1419:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(1);
    PC := 1426;
    D.Invoke(D.Target(1),6);
    Exit;
  B1426:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1431); goto B1431 end else begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.ExternalWord(D.Target(1),27);
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1407); goto B1407 end;
  B1440:
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),13);
    D.ForwardWords(v2,v3,64);
    PC := 1454;
    D.Invoke(D.Target(1),7);
    Exit;
  B1454:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1460); goto B1460 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1471); goto B1471 end else begin D.Step(1465); goto B1465 end;
  B1465:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1469;
    D.Invoke(D.Target(1),5);
    Exit;
  B1469:
    begin D.Step(1476); goto B1476 end;
  B1471:
    v1 := D.Words[D.Global(2)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1476;
    D.Invoke(D.Target(1),4);
    Exit;
  B1476:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1481;
    D.Invoke(D.Target(1),17);
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(1488); goto B1488 end else begin D.Step(1485); goto B1485 end;
  B1485:
    D.Trap('TRAP 72');
    Exit;
  B1488:
    D.Words[D.ExternalAddress(D.Target(1),7)] := 0;
    D.Words[D.ExternalAddress(D.Target(1),9)] := 1;
    v1 := D.ExternalWord(D.Target(1),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1503;
    D.Invoke(D.Target(3),3);
    Exit;
  B1503:
    PC := 1506;
    D.Invoke(D.Target(4),8);
    Exit;
  B1506:
    D.ResultWord(2);
    PC := 1510;
    D.Invoke(D.Target(2),14);
    Exit;
  B1510:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1515;
  begin
    case PC of
      1515: goto B1515;
    else D.Trap('invalid continuation') end;
  B1515:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..76: Routine3;
    77..141: Routine4;
    142..163: Routine5;
    164..243: Routine7;
    247..326: Routine8;
    332..392: Routine6;
    396..438: Routine9;
    439..774: Routine2;
    791..849: Routine13;
    851..964: Routine12;
    966..1074: Routine11;
    1084..1124: Routine14;
    1148..1294: Routine10;
    1305..1510: Routine1;
    1515..1515: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
