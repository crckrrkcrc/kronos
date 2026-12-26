unit ExAot577_dry;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib286p/dry.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init577(var Image: TCodeModule);
procedure Run577(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init577(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    100,114,121,0,68,72,82,89,83,84,79,78,69,32,80,82,79,71,82,65,77,44,32,83,79,77,69,32,83,84,82,73,
    78,71,0,0,98,101,103,105,110,92,110,0,68,72,82,89,83,84,79,78,69,32,80,82,79,71,82,65,77,59,32,50,
    39,78,68,32,83,84,82,73,78,71,0,0,84,104,105,115,32,109,97,99,104,105,110,101,32,98,101,110,99,104,109,97,
    114,107,115,32,97,116,32,37,100,32,100,114,121,115,116,111,110,101,115,47,115,101,99,111,110,100,46,92,110,0,0,0,
    246,1,0,0,250,1,0,0,8,2,0,0,20,2,0,0,12,2,0,0,6,3,0,0,162,2,0,0,179,2,0,0,
    74,1,0,0,142,1,0,0,174,1,0,0,194,1,0,0,210,1,0,0,216,1,0,0,21,2,0,0,52,2,0,0,
    52,0,0,0,246,2,0,0,7,0,0,0,144,10,0,0,6,0,0,0,52,0,0,0);

  begin with Image do begin
    Name := 'dry'; Path := Name+'.pas';
    Pool := 37; Procs := 13; Code := Procs;
    Multi := 2; Extra := 2756;
    Globals := 17; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 861;
    Imports[1].Target := 860;
  end end;

procedure Run577(var PC: Integer; const D: TDirectContext);
  procedure Routine11;
  label B52, B72, B80, B90, B94, B110, B141, B145, B153, B154, B155, B170, B172, B177, B196, B201, B206, B208, B220, B226, B230, B234, B244, B288, B298, B302, B327;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      52: goto B52;
      72: goto B72;
      80: goto B80;
      90: goto B90;
      94: goto B94;
      110: goto B110;
      141: goto B141;
      145: goto B145;
      153: goto B153;
      154: goto B154;
      155: goto B155;
      170: goto B170;
      172: goto B172;
      177: goto B177;
      196: goto B196;
      201: goto B201;
      206: goto B206;
      208: goto B208;
      220: goto B220;
      226: goto B226;
      230: goto B230;
      234: goto B234;
      244: goto B244;
      288: goto B288;
      298: goto B298;
      302: goto B302;
      327: goto B327;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(16);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+17)] := v4;
    D.ResultWord(0);
    PC := 72;
    D.Invoke(D.Target(2),5);
    Exit;
  B72:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 9999;
    begin D.Step(80); goto B80 end;
  B80:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(80); goto B80 end else begin D.Step(90); goto B90 end;
  B90:
    D.ResultWord(0);
    PC := 94;
    D.Invoke(D.Target(2),5);
    Exit;
  B94:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Global(9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Global(8)] := v5;
    v6 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v7)+1)] := 0;
    v8 := D.Words[D.Global(8)];
    D.ResultWord(v8);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Argument();
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+3)] := 40;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Pool()+1;
    D.ForwardWords(v3,v4,8);
    v5 := D.Words[D.Global(8)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v6,v7,8);
    D.Words[D.Global(5)] := 32;
    v8 := D.Pool()+9;
    v9 := -(1);
    D.ResultWord(v8);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 141;
    D.Invoke(D.Target(1),5);
    Exit;
  B141:
    D.ResultWord(0);
    PC := 145;
    D.Invoke(D.Target(2),5);
    Exit;
  B145:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 9999;
    begin D.Step(153); goto B153 end;
  B153:
    PC := 154;
    D.Enter(7,D.Frame^);
    Exit;
  B154:
    PC := 155;
    D.Enter(6,D.Frame^);
    Exit;
  B155:
    D.Words[D.Check(D.Frame^+4)] := 2;
    D.Words[D.Check(D.Frame^+5)] := 3;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+11;
    D.ForwardWords(v1,v2,8);
    D.Words[D.Check(D.Frame^+9)] := 1;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 170;
    D.Enter(2,D.Frame^);
    Exit;
  B170:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(3)] := v2;
    begin D.Step(172); goto B172 end;
  B172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(201); goto B201 end else begin D.Step(177); goto B177 end;
  B177:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(5) * (v1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := -(32768);
    if (v4<v5) or (v4>32767) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(D.Frame^+6);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 196;
    D.Enter(9,D.Frame^);
    Exit;
  B196:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(172); goto B172 end;
  B201:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 206;
    D.Enter(10,D.Frame^);
    Exit;
  B206:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 208;
    D.Enter(3,D.Frame^);
    Exit;
  B208:
    D.Words[D.Check(D.Frame^+8)] := 65;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.Step(244); goto B244 end else begin D.Step(220); goto B220 end;
  B220:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(67);
    PC := 226;
    D.Enter(1,D.Frame^);
    Exit;
  B226:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(234); goto B234 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 234;
    D.Enter(8,D.Frame^);
    Exit;
  B234:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(220); goto B220 end else begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := -(32768);
    if (v3<v4) or (v3>32767) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v3;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v3,v5,kdQuot);
    v7 := -(32768);
    if (v6<v7) or (v6>32767) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v6;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(7) * (v10));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := -(32768);
    if (v13<v14) or (v13>32767) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v13;
    v15 := D.Check(D.Frame^+4);
    D.ResultWord(v15);
    PC := 288;
    D.Enter(4,D.Frame^);
    Exit;
  B288:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(153); goto B153 end else begin D.Step(298); goto B298 end;
  B298:
    D.ResultWord(0);
    PC := 302;
    D.Invoke(D.Target(2),5);
    Exit;
  B302:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Pool()+19;
    v7 := D.Reserve(0);
    v8 := D.Words[D.Check(D.Frame^+13)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(500000,v8,kdQuot);
    D.Store(v9);
    D.ResultWord(v6);
    D.ResultWord(49);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 327;
    D.Invoke(D.Target(1),5);
    Exit;
  B327:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B330, B360, B366, B377, B391, B392;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      330: goto B330;
      360: goto B360;
      366: goto B366;
      377: goto B377;
      391: goto B391;
      392: goto B392;
    else D.Trap('invalid continuation') end;
  B330:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(8)];
    D.ForwardWords(v3,v4,12);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := 5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := -(32768);
    if (v9<v10) or (v9>32767) then D.Trap('range');
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v12)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.ResultWord(v16);
    PC := 360;
    D.Enter(5,D.Frame^);
    Exit;
  B360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(392); goto B392 end else begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+3)] := 6;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (2));
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 377;
    D.Enter(8,D.Frame^);
    Exit;
  B377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v9) + (3));
    D.ResultWord(v7);
    D.ResultWord(10);
    D.ResultWord(v10);
    PC := 391;
    D.Enter(9,D.Frame^);
    Exit;
  B391:
    D.ReturnFrame();
    Exit;
  B392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ForwardWords(v1,v2,12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B398, B401, B407, B425, B429;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      398: goto B398;
      401: goto B401;
      407: goto B407;
      425: goto B425;
      429: goto B429;
    else D.Trap('invalid continuation') end;
  B398:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := D.Words[D.Check(v1)]+10;
    begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(425); goto B425 end else begin D.Step(407); goto B407 end;
  B407:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := -(32768);
    if (v5<v6) or (v5>32767) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+0)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(401); goto B401 end else begin D.Step(429); goto B429 end;
  B429:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B430, B434, B440, B443, B449;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      430: goto B430;
      434: goto B434;
      440: goto B440;
      443: goto B443;
      449: goto B449;
    else D.Trap('invalid continuation') end;
  B430:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    if v2=0 then begin D.Step(440); goto B440 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(443); goto B443 end;
  B440:
    D.Words[D.Global(2)] := 100;
    begin D.Step(443); goto B443 end;
  B443:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 449;
    D.Enter(9,D.Frame^);
    Exit;
  B449:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B450, B460, B461;
  var v1, v2: LongInt;
  begin
    case PC of
      450: goto B450;
      460: goto B460;
      461: goto B461;
    else D.Trap('invalid continuation') end;
  B450:
    D.Reserve(1);
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 65);
    D.Words[D.Check(D.Frame^+4)] := v2;
    if v2<>0 then begin D.ResultWord(1); begin D.Step(461); goto B461 end end else begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(5)] := 66;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B466;
  begin
    case PC of
      466: goto B466;
    else D.Trap('invalid continuation') end;
  B466:
    D.Words[D.Global(4)] := 65;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B472, B487, B490, B493, B499, B502, B506, B512, B516, B520, B524, B528, B532;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      472: goto B472;
      487: goto B487;
      490: goto B490;
      493: goto B493;
      499: goto B499;
      502: goto B502;
      506: goto B506;
      512: goto B512;
      516: goto B516;
      520: goto B520;
      524: goto B524;
      528: goto B528;
      532: goto B532;
    else D.Trap('invalid continuation') end;
  B472:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+32;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>4) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 487;
    D.Enter(12,D.Frame^);
    Exit;
  B487:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(493); goto B493 end else begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(493); goto B493 end;
  B493:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(528); goto B528 end else begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B506:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 > 100);
    if v2=0 then begin D.Step(516); goto B516 end else begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B528:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B532:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B533;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      533: goto B533;
    else D.Trap('invalid continuation') end;
  B533:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := -(32768);
    if (v5<v6) or (v5>32767) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v5;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := -(32768);
    if (v10<v11) or (v10>32767) then D.Trap('range');
    D.Words[D.Check(Int64(v7)+0)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B564, B632, B651;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      564: goto B564;
      632: goto B632;
      651: goto B651;
    else D.Trap('invalid continuation') end;
  B564:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := -(32768);
    if (v2<v3) or (v2>32767) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(32768);
    if (v6<v7) or (v6>32767) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    v14 := -(32768);
    if (v13<v14) or (v13>32767) then D.Trap('range');
    D.Words[D.Check(Int64(v8)+(v10))] := v13;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Check(Int64(v16)+30);
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := -(32768);
    if (v18<v19) or (v18>32767) then D.Trap('range');
    D.Words[D.Check(Int64(v15)+(v17))] := v18;
    v20 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v20;
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := LongInt(Int64(v21) + (1));
    D.Words[D.Check(D.Frame^+10)] := v22;
    v23 := Ord(v20 <= v22);
    if v23=0 then begin D.Step(651); goto B651 end else begin D.Step(632); goto B632 end;
  B632:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v1)+Int64(v2)*52);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Int64(v3) + (v5));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(632); goto B632 end else begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+20);
    v4 := D.Check(Int64(v1)+Int64(v3)*52);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := -(32768);
    if (v8<v9) or (v8>32767) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    D.Words[D.Global(2)] := 5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B674, B687, B689;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      674: goto B674;
      687: goto B687;
      689: goto B689;
    else D.Trap('invalid continuation') end;
  B674:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(689); goto B689 end else begin D.Step(687); goto B687 end;
  B687:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B689:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B691, B697, B702, B711, B714, B722, B728, B734, B736, B742, B744, B750, B756;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      691: goto B691;
      697: goto B697;
      702: goto B702;
      711: goto B711;
      714: goto B714;
      722: goto B722;
      728: goto B728;
      734: goto B734;
      736: goto B736;
      742: goto B742;
      744: goto B744;
      750: goto B750;
      756: goto B756;
    else D.Trap('invalid continuation') end;
  B691:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(722); goto B722 end else begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 711;
    D.Enter(1,D.Frame^);
    Exit;
  B711:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(697); goto B697 end else begin D.Step(714); goto B714 end;
  B714:
    D.Words[D.Check(D.Frame^+7)] := 65;
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(697); goto B697 end;
  B722:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 87);
    if v2=0 then begin D.Step(736); goto B736 end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 90);
    if v2=0 then begin D.Step(736); goto B736 end else begin D.Step(734); goto B734 end;
  B734:
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 88);
    if v2=0 then begin D.Step(744); goto B744 end else begin D.Step(742); goto B742 end;
  B742:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(756); goto B756 end else begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],7);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B756:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B758, B770, B772;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      758: goto B758;
      770: goto B770;
      772: goto B772;
    else D.Trap('invalid continuation') end;
  B758:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>4) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(772); goto B772 end else begin D.Step(770); goto B770 end;
  B770:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B772:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B774, B783, B796, B801, B806, B823, B832, B833;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      774: goto B774;
      783: goto B783;
      796: goto B796;
      801: goto B801;
      806: goto B806;
      823: goto B823;
      832: goto B832;
      833: goto B833;
    else D.Trap('invalid continuation') end;
  B774:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(12)] := 51;
    begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(10)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(783); goto B783 end else begin D.Step(796); goto B796 end;
  B796:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(12)] := 51;
    begin D.Step(801); goto B801 end;
  B801:
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(13)] := 51;
    begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Check(Int64(v1)+Int64(v2)*52);
    v4 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v3)+(v4))] := 0;
    v5 := D.Words[D.Global(11)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Global(11)] := v6;
    v7 := D.Words[D.Global(13)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(806); goto B806 end else begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(801); goto B801 end else begin D.Step(832); goto B832 end;
  B832:
    PC := 833;
    D.Enter(11,D.Frame^);
    Exit;
  B833:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..327: Routine11;
    330..392: Routine3;
    398..429: Routine4;
    430..449: Routine5;
    450..461: Routine6;
    466..466: Routine7;
    472..532: Routine8;
    533..533: Routine9;
    564..651: Routine10;
    674..689: Routine1;
    691..756: Routine2;
    758..772: Routine12;
    774..833: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
