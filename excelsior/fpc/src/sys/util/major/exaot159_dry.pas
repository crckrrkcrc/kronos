unit ExAot159_dry;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/dry.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init159(var Image: TCodeModule);
procedure Run159(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init159(var Image: TCodeModule);
  const DataBytes: array[0..247] of Byte = (
    100,114,121,0,68,72,82,89,83,84,79,78,69,32,80,82,79,71,82,65,77,44,32,83,79,77,69,32,83,84,82,73,
    78,71,0,0,68,72,82,89,83,84,79,78,69,32,80,82,79,71,82,65,77,59,32,50,39,78,68,32,83,84,82,73,
    78,71,0,0,68,114,121,115,116,111,110,101,32,116,105,109,101,32,102,111,114,32,37,100,32,112,97,115,115,101,115,32,
    61,32,37,46,50,102,92,110,0,0,0,0,84,104,105,115,32,109,97,99,104,105,110,101,32,98,101,110,99,104,109,97,
    114,107,115,32,97,116,32,37,100,32,100,114,121,115,116,111,110,101,115,47,115,101,99,111,110,100,32,92,110,0,0,0,
    212,1,0,0,216,1,0,0,230,1,0,0,242,1,0,0,234,1,0,0,170,2,0,0,72,2,0,0,89,2,0,0,
    58,1,0,0,118,1,0,0,142,1,0,0,162,1,0,0,178,1,0,0,184,1,0,0,243,1,0,0,2,2,0,0,
    52,0,0,0,156,2,0,0,7,0,0,0,144,10,0,0,6,0,0,0,52,0,0,0);

  begin with Image do begin
    Name := 'dry'; Path := Name+'.pas';
    Pool := 45; Procs := 13; Code := Procs;
    Multi := 2; Extra := 2756;
    Globals := 19; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 41;
    Imports[2].Target := 43;
    Imports[3].Target := 37;
  end end;

procedure Run159(var PC: Integer; const D: TDirectContext);
  procedure Routine11;
  label B52, B64, B74, B84, B88, B97, B103, B110, B132, B142, B143, B144, B159, B161, B166, B177, B182, B187, B189, B201, B207, B211, B215, B225, B244, B254, B258, B290, B311;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      52: goto B52;
      64: goto B64;
      74: goto B74;
      84: goto B84;
      88: goto B88;
      97: goto B97;
      103: goto B103;
      110: goto B110;
      132: goto B132;
      142: goto B142;
      143: goto B143;
      144: goto B144;
      159: goto B159;
      161: goto B161;
      166: goto B166;
      177: goto B177;
      182: goto B182;
      187: goto B187;
      189: goto B189;
      201: goto B201;
      207: goto B207;
      211: goto B211;
      215: goto B215;
      225: goto B225;
      244: goto B244;
      254: goto B254;
      258: goto B258;
      290: goto B290;
      311: goto B311;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(14);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.ResultWord(0);
    PC := 64;
    D.Invoke(D.Target(2),5);
    Exit;
  B64:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 99999;
    begin D.Step(74); goto B74 end;
  B74:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(74); goto B74 end else begin D.Step(84); goto B84 end;
  B84:
    D.ResultWord(0);
    PC := 88;
    D.Invoke(D.Target(2),5);
    Exit;
  B88:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Global(9);
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 97;
    D.Invoke(D.Target(1),1);
    Exit;
  B97:
    v1 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 103;
    D.Invoke(D.Target(1),1);
    Exit;
  B103:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v4);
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
    D.ResultWord(0);
    PC := 132;
    D.Invoke(D.Target(2),5);
    Exit;
  B132:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 99999;
    begin D.Step(142); goto B142 end;
  B142:
    PC := 143;
    D.Enter(7,D.Frame^);
    Exit;
  B143:
    PC := 144;
    D.Enter(6,D.Frame^);
    Exit;
  B144:
    D.Words[D.Check(D.Frame^+4)] := 2;
    D.Words[D.Check(D.Frame^+5)] := 3;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+9;
    D.ForwardWords(v1,v2,8);
    D.Words[D.Check(D.Frame^+9)] := 1;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 159;
    D.Enter(2,D.Frame^);
    Exit;
  B159:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.Words[D.Global(3)] := v2;
    begin D.Step(161); goto B161 end;
  B161:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(182); goto B182 end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(5) * (v1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(D.Frame^+6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 177;
    D.Enter(9,D.Frame^);
    Exit;
  B177:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(161); goto B161 end;
  B182:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 187;
    D.Enter(10,D.Frame^);
    Exit;
  B187:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 189;
    D.Enter(3,D.Frame^);
    Exit;
  B189:
    D.Words[D.Check(D.Frame^+8)] := 65;
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.Step(225); goto B225 end else begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(67);
    PC := 207;
    D.Enter(1,D.Frame^);
    Exit;
  B207:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    if v4=0 then begin D.Step(215); goto B215 end else begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 215;
    D.Enter(8,D.Frame^);
    Exit;
  B215:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(201); goto B201 end else begin D.Step(225); goto B225 end;
  B225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(7) * (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) - (v10));
    D.Words[D.Check(D.Frame^+5)] := v11;
    v12 := D.Check(D.Frame^+4);
    D.ResultWord(v12);
    PC := 244;
    D.Enter(4,D.Frame^);
    Exit;
  B244:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(142); goto B142 end else begin D.Step(254); goto B254 end;
  B254:
    D.ResultWord(0);
    PC := 258;
    D.Invoke(D.Target(2),5);
    Exit;
  B258:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Pool()+17;
    v7 := D.Reserve(0);
    D.Store(100000);
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := RealBits(v8);
    if RealValue(1112014848)=0 then D.Trap('real division by zero');
    v10 := RealBits(RealValue(v9) / RealValue(1112014848));
    D.Store(v10);
    D.ResultWord(v6);
    D.ResultWord(36);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 290;
    D.Invoke(D.Target(3),12);
    Exit;
  B290:
    D.Release(2);
    v1 := D.Pool()+27;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+13)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(5000000,v3,kdDiv);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(49);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 311;
    D.Invoke(D.Target(3),12);
    Exit;
  B311:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B314, B336, B342, B353, B367, B368;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      314: goto B314;
      336: goto B336;
      342: goto B342;
      353: goto B353;
      367: goto B367;
      368: goto B368;
    else D.Trap('invalid continuation') end;
  B314:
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
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.ResultWord(v15);
    PC := 336;
    D.Enter(5,D.Frame^);
    Exit;
  B336:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(368); goto B368 end else begin D.Step(342); goto B342 end;
  B342:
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
    PC := 353;
    D.Enter(8,D.Frame^);
    Exit;
  B353:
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
    PC := 367;
    D.Enter(9,D.Frame^);
    Exit;
  B367:
    D.ReturnFrame();
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ForwardWords(v1,v2,12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B374, B377, B383, B393, B397;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      374: goto B374;
      377: goto B377;
      383: goto B383;
      393: goto B393;
      397: goto B397;
    else D.Trap('invalid continuation') end;
  B374:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := D.Words[D.Check(v1)]+10;
    begin D.Step(377); goto B377 end;
  B377:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 65);
    if v2=0 then begin D.Step(393); goto B393 end else begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(Int64(v2)+0)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(377); goto B377 end else begin D.Step(397); goto B397 end;
  B397:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B398, B402, B408, B411, B417;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      398: goto B398;
      402: goto B402;
      408: goto B408;
      411: goto B411;
      417: goto B417;
    else D.Trap('invalid continuation') end;
  B398:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    if v2=0 then begin D.Step(408); goto B408 end else begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(411); goto B411 end;
  B408:
    D.Words[D.Global(2)] := 100;
    begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 417;
    D.Enter(9,D.Frame^);
    Exit;
  B417:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B418, B428, B429;
  var v1, v2: LongInt;
  begin
    case PC of
      418: goto B418;
      428: goto B428;
      429: goto B429;
    else D.Trap('invalid continuation') end;
  B418:
    D.Reserve(1);
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 = 65);
    D.Words[D.Check(D.Frame^+4)] := v2;
    if v2<>0 then begin D.ResultWord(1); begin D.Step(429); goto B429 end end else begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    begin D.Step(429); goto B429 end;
  B429:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(5)] := 66;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B434;
  begin
    case PC of
      434: goto B434;
    else D.Trap('invalid continuation') end;
  B434:
    D.Words[D.Global(4)] := 65;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B440, B453, B456, B459, B465, B468, B472, B478, B482, B486, B490, B494, B498;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      440: goto B440;
      453: goto B453;
      456: goto B456;
      459: goto B459;
      465: goto B465;
      468: goto B468;
      472: goto B472;
      478: goto B478;
      482: goto B482;
      486: goto B486;
      490: goto B490;
      494: goto B494;
      498: goto B498;
    else D.Trap('invalid continuation') end;
  B440:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+40;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 453;
    D.Enter(12,D.Frame^);
    Exit;
  B453:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(459); goto B459 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(494); goto B494 end else begin D.Step(465); goto B465 end;
  B465:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B472:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 > 100);
    if v2=0 then begin D.Step(482); goto B482 end else begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B486:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B494:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B498:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B499;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      499: goto B499;
    else D.Trap('invalid continuation') end;
  B499:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (2));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B514, B550, B569;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      514: goto B514;
      550: goto B550;
      569: goto B569;
    else D.Trap('invalid continuation') end;
  B514:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    D.Words[D.Check(Int64(v6)+(v8))] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Check(Int64(v13)+30);
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+(v14))] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+10)] := v18;
    v19 := Ord(v16 <= v18);
    if v19=0 then begin D.Step(569); goto B569 end else begin D.Step(550); goto B550 end;
  B550:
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
    if v10=0 then begin D.Step(550); goto B550 end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+20);
    v4 := D.Check(Int64(v1)+Int64(v3)*52);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    D.Words[D.Global(2)] := 5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B584, B597, B599;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      584: goto B584;
      597: goto B597;
      599: goto B599;
    else D.Trap('invalid continuation') end;
  B584:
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
    if v5=0 then begin D.Step(599); goto B599 end else begin D.Step(597); goto B597 end;
  B597:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B599:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B601, B607, B612, B621, B624, B632, B638, B644, B646, B652, B654, B660, B666;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      601: goto B601;
      607: goto B607;
      612: goto B612;
      621: goto B621;
      624: goto B624;
      632: goto B632;
      638: goto B638;
      644: goto B644;
      646: goto B646;
      652: goto B652;
      654: goto B654;
      660: goto B660;
      666: goto B666;
    else D.Trap('invalid continuation') end;
  B601:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(632); goto B632 end else begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 621;
    D.Enter(1,D.Frame^);
    Exit;
  B621:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(607); goto B607 end else begin D.Step(624); goto B624 end;
  B624:
    D.Words[D.Check(D.Frame^+7)] := 65;
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(607); goto B607 end;
  B632:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 87);
    if v2=0 then begin D.Step(646); goto B646 end else begin D.Step(638); goto B638 end;
  B638:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 90);
    if v2=0 then begin D.Step(646); goto B646 end else begin D.Step(644); goto B644 end;
  B644:
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(646); goto B646 end;
  B646:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 88);
    if v2=0 then begin D.Step(654); goto B654 end else begin D.Step(652); goto B652 end;
  B652:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(666); goto B666 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],7);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B666:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B668, B678, B680;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      668: goto B668;
      678: goto B678;
      680: goto B680;
    else D.Trap('invalid continuation') end;
  B668:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(680); goto B680 end else begin D.Step(678); goto B678 end;
  B678:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B680:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B682, B691, B704, B709, B714, B731, B740, B741;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      682: goto B682;
      691: goto B691;
      704: goto B704;
      709: goto B709;
      714: goto B714;
      731: goto B731;
      740: goto B740;
      741: goto B741;
    else D.Trap('invalid continuation') end;
  B682:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(12)] := 51;
    begin D.Step(691); goto B691 end;
  B691:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(10)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(691); goto B691 end else begin D.Step(704); goto B704 end;
  B704:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(12)] := 51;
    begin D.Step(709); goto B709 end;
  B709:
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(13)] := 51;
    begin D.Step(714); goto B714 end;
  B714:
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
    if v8=0 then begin D.Step(714); goto B714 end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(709); goto B709 end else begin D.Step(740); goto B740 end;
  B740:
    PC := 741;
    D.Enter(11,D.Frame^);
    Exit;
  B741:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..311: Routine11;
    314..368: Routine3;
    374..397: Routine4;
    398..417: Routine5;
    418..429: Routine6;
    434..434: Routine7;
    440..498: Routine8;
    499..499: Routine9;
    514..569: Routine10;
    584..599: Routine1;
    601..666: Routine2;
    668..680: Routine12;
    682..741: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
