unit ExAot557_ModelFS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/ModelFS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init557(var Image: TCodeModule);
procedure Run557(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init557(var Image: TCodeModule);
  const DataBytes: array[0..203] of Byte = (
    77,111,100,101,108,70,83,0,240,210,201,32,222,212,197,206,201,201,32,198,193,202,204,193,32,0,0,0,240,210,201,32,
    218,193,208,201,211,201,32,198,193,202,204,193,32,0,0,0,240,210,201,32,207,212,203,210,217,212,201,201,32,198,193,202,
    204,193,32,0,240,210,201,32,211,207,218,196,193,206,201,201,32,198,193,202,204,193,32,0,240,210,201,32,218,193,203,210,
    217,212,201,201,32,198,193,202,204,193,32,0,32,58,0,0,118,0,0,0,133,0,0,0,148,0,0,0,163,0,0,0,
    178,0,0,0,7,4,0,0,26,1,0,0,107,1,0,0,234,1,0,0,137,2,0,0,122,3,0,0,126,3,0,0,
    128,3,0,0,48,0,0,0,57,0,0,0,75,0,0,0,96,0,0,0,6,0,0,0,100,0,0,0,4,0,0,0,
    21,0,0,0,3,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'ModelFS'; Path := Name+'.pas';
    Pool := 33; Procs := 12; Code := Procs;
    Multi := 3; Extra := 129;
    Globals := 20; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 853;
    Imports[2].Target := 851;
    Imports[3].Target := 850;
    Imports[4].Target := 852;
    Imports[5].Target := 844;
    Imports[6].Target := 843;
  end end;

procedure Run557(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B48;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      48: goto B48;
    else D.Trap('invalid continuation') end;
  B48:
    D.Reserve(2);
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
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B57;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      57: goto B57;
    else D.Trap('invalid continuation') end;
  B57:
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
  procedure Routine10;
  label B75;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      75: goto B75;
    else D.Trap('invalid continuation') end;
  B75:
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
  procedure Routine11;
  label B96, B108, B109, B115, B118, B131, B133, B146, B148, B161, B163, B176, B178, B191, B193, B197, B204, B214, B220, B231, B243, B254, B264, B269, B277, B281;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      96: goto B96;
      108: goto B108;
      109: goto B109;
      115: goto B115;
      118: goto B118;
      131: goto B131;
      133: goto B133;
      146: goto B146;
      148: goto B148;
      161: goto B161;
      163: goto B163;
      176: goto B176;
      178: goto B178;
      191: goto B191;
      193: goto B193;
      197: goto B197;
      204: goto B204;
      214: goto B214;
      220: goto B220;
      231: goto B231;
      243: goto B243;
      254: goto B254;
      264: goto B264;
      269: goto B269;
      277: goto B277;
      281: goto B281;
    else D.Trap('invalid continuation') end;
  B96:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+28;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(109); goto B109 end else begin D.Step(108); goto B108 end;
  B108:
    D.ReturnFrame();
    Exit;
  B109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(193); goto B193 end else begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B118:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(17);
    PC := 131;
    D.Invoke(D.Target(3),3);
    Exit;
  B131:
    begin D.Step(197); goto B197 end;
  B133:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(17);
    PC := 146;
    D.Invoke(D.Target(3),3);
    Exit;
  B146:
    begin D.Step(197); goto B197 end;
  B148:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+12;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 161;
    D.Invoke(D.Target(3),3);
    Exit;
  B161:
    begin D.Step(197); goto B197 end;
  B163:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+17;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 176;
    D.Invoke(D.Target(3),3);
    Exit;
  B176:
    begin D.Step(197); goto B197 end;
  B178:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 191;
    D.Invoke(D.Target(3),3);
    Exit;
  B191:
    begin D.Step(197); goto B197 end;
  B193:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(80);
    PC := 204;
    D.Invoke(D.Target(2),1);
    Exit;
  B204:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(80);
    D.SaveValues();
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(80);
    PC := 214;
    D.Invoke(D.Target(3),1);
    Exit;
  B214:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 220;
    D.Invoke(D.Target(3),7);
    Exit;
  B220:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 231;
    D.Invoke(D.Target(3),5);
    Exit;
  B231:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 243;
    D.Invoke(D.Target(3),5);
    Exit;
  B243:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(80);
    PC := 254;
    D.Invoke(D.Target(3),5);
    Exit;
  B254:
    v1 := D.ExternalWord(D.Target(4),2);
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(46);
    PC := 264;
    D.Invoke(D.Target(3),6);
    Exit;
  B264:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(277); goto B277 end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(4100);
    PC := 277;
    D.Invoke(D.Target(7),3);
    Exit;
  B277:
    D.ResultWord(4);
    PC := 281;
    D.Invoke(D.Target(4),4);
    Exit;
  B281:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B282, B298, B308, B310, B317, B325, B329, B353, B357;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      282: goto B282;
      298: goto B298;
      308: goto B308;
      310: goto B310;
      317: goto B317;
      325: goto B325;
      329: goto B329;
      353: goto B353;
      357: goto B357;
    else D.Trap('invalid continuation') end;
  B282:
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
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 298;
    D.Invoke(D.Target(3),3);
    Exit;
  B298:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Token(0,8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 308;
    D.Invoke(D.Target(1),5);
    Exit;
  B308:
    D.ResultWord(2);
    PC := 310;
    D.Enter(11,D.Frame^);
    Exit;
  B310:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(325); goto B325 end else begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(4100);
    PC := 325;
    D.Invoke(D.Target(7),1);
    Exit;
  B325:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(329); goto B329 end;
  B329:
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
    if v9=0 then begin D.Step(329); goto B329 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 357;
    D.Invoke(D.Target(1),9);
    Exit;
  B357:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Global(2)] := v2;
    D.Words[D.Global(8)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B363, B379, B393, B396, B400, B405, B407, B412, B414, B419, B421, B426, B434, B438, B462, B473, B489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      363: goto B363;
      379: goto B379;
      393: goto B393;
      396: goto B396;
      400: goto B400;
      405: goto B405;
      407: goto B407;
      412: goto B412;
      414: goto B414;
      419: goto B419;
      421: goto B421;
      426: goto B426;
      434: goto B434;
      438: goto B438;
      462: goto B462;
      473: goto B473;
      489: goto B489;
    else D.Trap('invalid continuation') end;
  B363:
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
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(31);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 379;
    D.Invoke(D.Target(3),3);
    Exit;
  B379:
    D.Words[D.Check(D.Frame^+6)] := 50000;
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Token(0,8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 393;
    D.Invoke(D.Target(1),5);
    Exit;
  B393:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(407); goto B407 end else begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 400;
    D.Invoke(D.Target(1),9);
    Exit;
  B400:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v2);
    PC := 405;
    D.Invoke(D.Target(1),2);
    Exit;
  B405:
    D.ResultWord(3);
    PC := 407;
    D.Enter(11,D.Frame^);
    Exit;
  B407:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 412;
    D.Invoke(D.Target(1),3);
    Exit;
  B412:
    D.ResultWord(3);
    PC := 414;
    D.Enter(11,D.Frame^);
    Exit;
  B414:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 419;
    D.Invoke(D.Target(1),16);
    Exit;
  B419:
    D.ResultWord(3);
    PC := 421;
    D.Enter(11,D.Frame^);
    Exit;
  B421:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(434); goto B434 end else begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(4100);
    PC := 434;
    D.Invoke(D.Target(7),2);
    Exit;
  B434:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(438); goto B438 end;
  B438:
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
    if v9=0 then begin D.Step(438); goto B438 end else begin D.Step(462); goto B462 end;
  B462:
    D.Words[D.Global(7)] := 1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 99;
    begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(473); goto B473 end else begin D.Step(489); goto B489 end;
  B489:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B490, B494, B500, B505, B521, B526, B531, B569, B571, B586, B611, B625, B644;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      490: goto B490;
      494: goto B494;
      500: goto B500;
      505: goto B505;
      521: goto B521;
      526: goto B526;
      531: goto B531;
      569: goto B569;
      571: goto B571;
      586: goto B586;
      611: goto B611;
      625: goto B625;
      644: goto B644;
    else D.Trap('invalid continuation') end;
  B490:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Words[D.Global(8)];
    v2 := SarLongInt(v1,10 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 3);
    if v2=0 then begin D.Step(526); goto B526 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(Int64(v3)+(1024))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(526); goto B526 end else begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(500); goto B500 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(571); goto B571 end else begin D.Step(531); goto B531 end;
  B531:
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
    v11 := D.Words[D.Global(10)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    if (v12<0) or (v12>3) then D.Trap('range');
    v13 := D.Check(Int64(v11)+Int64(v12)*1025);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(4096);
    PC := 569;
    D.Invoke(D.Target(1),11);
    Exit;
  B569:
    D.ResultWord(0);
    PC := 571;
    D.Enter(11,D.Frame^);
    Exit;
  B571:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (1023);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 > 1024);
    if v5=0 then begin D.Step(625); goto B625 end else begin D.Step(586); goto B586 end;
  B586:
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
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 611;
    D.Invoke(D.Target(6),1);
    Exit;
  B611:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v5)],v6);
    begin D.Step(494); goto B494 end;
  B625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>1023) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 644;
    D.Invoke(D.Target(6),1);
    Exit;
  B644:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B649, B657, B660, B666, B671, B687, B692, B697, B721, B748, B750, B766, B785, B787, B803, B805, B820, B845, B859, B878, B887, B889;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      649: goto B649;
      657: goto B657;
      660: goto B660;
      666: goto B666;
      671: goto B671;
      687: goto B687;
      692: goto B692;
      697: goto B697;
      721: goto B721;
      748: goto B748;
      750: goto B750;
      766: goto B766;
      785: goto B785;
      787: goto B787;
      803: goto B803;
      805: goto B805;
      820: goto B820;
      845: goto B845;
      859: goto B859;
      878: goto B878;
      887: goto B887;
      889: goto B889;
    else D.Trap('invalid continuation') end;
  B649:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(660); goto B660 end else begin D.Step(657); goto B657 end;
  B657:
    D.Trap('TRAP 72');
    Exit;
  B660:
    v1 := D.Words[D.Global(8)];
    v2 := SarLongInt(v1,10 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 3);
    if v2=0 then begin D.Step(692); goto B692 end else begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(Int64(v3)+(1024))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(692); goto B692 end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(666); goto B666 end;
  B692:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(805); goto B805 end else begin D.Step(697); goto B697 end;
  B697:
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
    if v8=0 then begin D.Step(766); goto B766 end else begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(Int64(v4)+(1024))];
    v6 := D.Words[D.Global(10)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>3) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*1025);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(4096);
    PC := 748;
    D.Invoke(D.Target(1),12);
    Exit;
  B748:
    D.ResultWord(1);
    PC := 750;
    D.Enter(11,D.Frame^);
    Exit;
  B750:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(Int64(v4)+(1024))];
    D.ResultWord(v1);
    D.ResultWord(99);
    D.ResultWord(v5);
    PC := 766;
    D.Enter(10,D.Frame^);
    Exit;
  B766:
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
    PC := 785;
    D.Enter(9,D.Frame^);
    Exit;
  B785:
    v1 := D.Argument();
    if v1=0 then begin D.Step(805); goto B805 end else begin D.Step(787); goto B787 end;
  B787:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*1025);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4096);
    PC := 803;
    D.Invoke(D.Target(1),11);
    Exit;
  B803:
    D.ResultWord(0);
    PC := 805;
    D.Enter(11,D.Frame^);
    Exit;
  B805:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (1023);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 > 1024);
    if v5=0 then begin D.Step(859); goto B859 end else begin D.Step(820); goto B820 end;
  B820:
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
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 845;
    D.Invoke(D.Target(6),1);
    Exit;
  B845:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v5)],v6);
    begin D.Step(660); goto B660 end;
  B859:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 878;
    D.Invoke(D.Target(6),1);
    Exit;
  B878:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(889); goto B889 end else begin D.Step(887); goto B887 end;
  B887:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(889); goto B889 end;
  B889:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B890;
  var v1, v2: LongInt;
  begin
    case PC of
      890: goto B890;
    else D.Trap('invalid continuation') end;
  B890:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B894;
  var v1: LongInt;
  begin
    case PC of
      894: goto B894;
    else D.Trap('invalid continuation') end;
  B894:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B896, B910, B911, B914, B922, B938, B965, B967, B976, B983, B986, B997, B999, B1008, B1016, B1018, B1022, B1024, B1028, B1030;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      896: goto B896;
      910: goto B910;
      911: goto B911;
      914: goto B914;
      922: goto B922;
      938: goto B938;
      965: goto B965;
      967: goto B967;
      976: goto B976;
      983: goto B983;
      986: goto B986;
      997: goto B997;
      999: goto B999;
      1008: goto B1008;
      1016: goto B1016;
      1018: goto B1018;
      1022: goto B1022;
      1024: goto B1024;
      1028: goto B1028;
      1030: goto B1030;
    else D.Trap('invalid continuation') end;
  B896:
    D.Reserve(5);
    v1 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(911); goto B911 end else begin D.Step(910); goto B910 end;
  B910:
    D.ReturnFrame();
    Exit;
  B911:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(1024); goto B1024 end else begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(3)];
    D.ForwardWords(v1,v2,8);
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 3;
    begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(Int64(v3)+(1024))];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(967); goto B967 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(Int64(v4)+(1024))];
    v6 := D.Words[D.Global(10)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if (v7<0) or (v7>3) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*1025);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(4096);
    PC := 965;
    D.Invoke(D.Target(1),12);
    Exit;
  B965:
    D.ResultWord(1);
    PC := 967;
    D.Enter(11,D.Frame^);
    Exit;
  B967:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(922); goto B922 end else begin D.Step(976); goto B976 end;
  B976:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 983;
    D.Invoke(D.Target(1),10);
    Exit;
  B983:
    PC := 986;
    D.Invoke(D.Target(1),1);
    Exit;
  B986:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Token(0,8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(80);
    D.ResultWord(v3);
    PC := 997;
    D.Invoke(D.Target(1),15);
    Exit;
  B997:
    D.ResultWord(4);
    PC := 999;
    D.Enter(11,D.Frame^);
    Exit;
  B999:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(80);
    PC := 1008;
    D.Invoke(D.Target(3),3);
    Exit;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 1016;
    D.Invoke(D.Target(1),6);
    Exit;
  B1016:
    D.ResultWord(4);
    PC := 1018;
    D.Enter(11,D.Frame^);
    Exit;
  B1018:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 1022;
    D.Invoke(D.Target(1),17);
    Exit;
  B1022:
    D.ResultWord(4);
    PC := 1024;
    D.Enter(11,D.Frame^);
    Exit;
  B1024:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 1028;
    D.Invoke(D.Target(1),2);
    Exit;
  B1028:
    D.ResultWord(4);
    PC := 1030;
    D.Enter(11,D.Frame^);
    Exit;
  B1030:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1031, B1045;
  var v1: LongInt;
  begin
    case PC of
      1031: goto B1031;
      1045: goto B1045;
    else D.Trap('invalid continuation') end;
  B1031:
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(10)] := 2147483520;
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(4100);
    PC := 1045;
    D.Invoke(D.Target(7),1);
    Exit;
  B1045:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    48..48: Routine8;
    57..57: Routine9;
    75..75: Routine10;
    96..281: Routine11;
    282..357: Routine1;
    363..489: Routine2;
    490..644: Routine3;
    649..889: Routine4;
    890..890: Routine5;
    894..894: Routine6;
    896..1030: Routine7;
    1031..1045: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
