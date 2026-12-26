unit ExAot140_ipecho;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/ipecho.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init140(var Image: TCodeModule);
procedure Run140(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init140(var Image: TCodeModule);
  const DataBytes: array[0..83] of Byte = (
    105,112,101,99,104,111,0,0,97,114,99,48,0,0,0,0,196,1,0,0,52,0,0,0,68,0,0,0,77,0,0,0,
    94,0,0,0,163,0,0,0,212,0,0,0,228,0,0,0,29,1,0,0,234,0,0,0,104,1,0,0,57,1,0,0,
    169,1,0,0,6,0,0,0,4,0,0,0,5,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'ipecho'; Path := Name+'.pas';
    Pool := 4; Procs := 13; Code := Procs;
    Multi := 2; Extra := 8;
    Globals := 19; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 45;
    Imports[2].Target := 35;
    Imports[3].Target := 37;
    Imports[4].Target := 36;
    Imports[5].Target := 46;
    Imports[6].Target := 56;
    Imports[7].Target := 0;
    Imports[8].Target := 141;
    Imports[9].Target := 142;
  end end;

procedure Run140(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B52, B62, B63, B67;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      52: goto B52;
      62: goto B62;
      63: goto B63;
      67: goto B67;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(63); goto B63 end else begin D.Step(62); goto B62 end;
  B62:
    D.ReturnFrame();
    Exit;
  B63:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 67;
    D.Invoke(D.Target(3),12);
    Exit;
  B67:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B68;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      68: goto B68;
    else D.Trap('invalid continuation') end;
  B68:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B77, B93;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      77: goto B77;
      93: goto B93;
    else D.Trap('invalid continuation') end;
  B77:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Global(7)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 93;
    D.Invoke(D.Target(2),1);
    Exit;
  B93:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B94, B144, B148, B150, B154, B160;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      94: goto B94;
      144: goto B144;
      148: goto B148;
      150: goto B150;
      154: goto B154;
      160: goto B160;
    else D.Trap('invalid continuation') end;
  B94:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+6)] := 64;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+4)] := 31;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+7)] := 100;
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v12)+13)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+2)] := 31;
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+0)] := 0;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+3)] := v16;
    v17 := D.Words[D.Global(2)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.Store(v18);
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v19);
    PC := 144;
    D.IndirectCall();
    Exit;
  B144:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(150); goto B150 end else begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B150:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 154;
    D.Invoke(D.Target(3),15);
    Exit;
  B154:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 160;
    D.Invoke(D.Target(2),18);
    Exit;
  B160:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B163, B178, B179, B186, B208;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      163: goto B163;
      178: goto B178;
      179: goto B179;
      186: goto B186;
      208: goto B208;
    else D.Trap('invalid continuation') end;
  B163:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(179); goto B179 end else begin D.Step(178); goto B178 end;
  B178:
    D.ReturnFrame();
    Exit;
  B179:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Global(3);
    D.ResultWord(v2);
    PC := 186;
    D.Invoke(D.Target(2),19);
    Exit;
  B186:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Bytes[D.ByteIndex(v6,0)];
    D.Words[D.Check(Int64(v5)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 208;
    D.Invoke(D.Target(2),1);
    Exit;
  B208:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B212, B223, B227;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      212: goto B212;
      223: goto B223;
      227: goto B227;
    else D.Trap('invalid continuation') end;
  B212:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Global(4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 223;
    D.Invoke(D.Target(2),18);
    Exit;
  B223:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 227;
    D.Invoke(D.Target(3),12);
    Exit;
  B227:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B228, B232;
  var v1: LongInt;
  begin
    case PC of
      228: goto B228;
      232: goto B232;
    else D.Trap('invalid continuation') end;
  B228:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 232;
    D.Invoke(D.Target(1),2);
    Exit;
  B232:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B234, B280;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      234: goto B234;
      280: goto B280;
    else D.Trap('invalid continuation') end;
  B234:
    D.Reserve(1);
    v1 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 31;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Token(0,5);
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Token(0,6);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Token(0,3);
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Token(0,2);
    D.Words[D.Check(Int64(v9)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Token(0,1);
    D.Words[D.Check(Int64(v11)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+8)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Global(2)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.ResultWord(v14);
    D.SaveValues();
    D.Store(v16);
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    PC := 280;
    D.IndirectCall();
    Exit;
  B280:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B285, B298, B302, B304, B305, B309, B311;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      285: goto B285;
      298: goto B298;
      302: goto B302;
      304: goto B304;
      305: goto B305;
      309: goto B309;
      311: goto B311;
    else D.Trap('invalid continuation') end;
  B285:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(2)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Global(2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 298;
    D.Invoke(D.Target(1),3);
    Exit;
  B298:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(304); goto B304 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B304:
    PC := 305;
    D.Enter(9,D.Frame^);
    Exit;
  B305:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(311); goto B311 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B311:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B313, B323, B328, B330, B338, B344, B350, B352, B358;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      313: goto B313;
      323: goto B323;
      328: goto B328;
      330: goto B330;
      338: goto B338;
      344: goto B344;
      350: goto B350;
      352: goto B352;
      358: goto B358;
    else D.Trap('invalid continuation') end;
  B313:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 323;
    D.Invoke(D.Target(7),4);
    Exit;
  B323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(330); goto B330 end else begin D.Step(328); goto B328 end;
  B328:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    D.ResultWord(128);
    PC := 338;
    D.Invoke(D.Target(7),4);
    Exit;
  B338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(352); goto B352 end else begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 350;
    D.Invoke(D.Target(7),5);
    Exit;
  B350:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B352:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 358;
    D.Invoke(D.Target(2),18);
    Exit;
  B358:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B360, B373, B374, B376, B381, B390, B396, B402, B408, B413, B417, B421, B424;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      360: goto B360;
      373: goto B373;
      374: goto B374;
      376: goto B376;
      381: goto B381;
      390: goto B390;
      396: goto B396;
      402: goto B402;
      408: goto B408;
      413: goto B413;
      417: goto B417;
      421: goto B421;
      424: goto B424;
    else D.Trap('invalid continuation') end;
  B360:
    D.Reserve(2);
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 63;
    begin D.Step(373); goto B373 end;
  B373:
    PC := 374;
    D.Enter(11,D.Frame^);
    Exit;
  B374:
    v1 := D.Argument();
    if v1=0 then begin D.Step(381); goto B381 end else begin D.Step(376); goto B376 end;
  B376:
    D.ResultWord(128);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(373); goto B373 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 396;
    D.Invoke(D.Target(3),11);
    Exit;
  B396:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 402;
    D.Invoke(D.Target(3),11);
    Exit;
  B402:
    v1 := D.Token(0,7);
    D.ResultWord(v1);
    PC := 408;
    D.Invoke(D.Target(5),6);
    Exit;
  B408:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 413;
    D.Enter(8,D.Frame^);
    Exit;
  B413:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(421); goto B421 end else begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B421:
    PC := 424;
    D.Invoke(D.Target(5),8);
    Exit;
  B424:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B425, B429, B433, B440, B445, B447, B450;
  var v1, v2: LongInt;
  begin
    case PC of
      425: goto B425;
      429: goto B429;
      433: goto B433;
      440: goto B440;
      445: goto B445;
      447: goto B447;
      450: goto B450;
    else D.Trap('invalid continuation') end;
  B425:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(429); goto B429 end;
  B429:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 433;
    D.Invoke(D.Target(3),15);
    Exit;
  B433:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(429); goto B429 end else begin D.Step(440); goto B440 end;
  B440:
    v1 := D.Global(4);
    D.ResultWord(v1);
    PC := 445;
    D.Invoke(D.Target(2),19);
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 447;
    D.Enter(4,D.Frame^);
    Exit;
  B447:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(429); goto B429 end else begin D.Step(450); goto B450 end;
  B450:
    begin D.Step(429); goto B429 end;
  end;
  procedure Routine0;
  label B452, B461, B462;
  begin
    case PC of
      452: goto B452;
      461: goto B461;
      462: goto B462;
    else D.Trap('invalid continuation') end;
  B452:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    PC := 461;
    D.Enter(10,D.Frame^);
    Exit;
  B461:
    PC := 462;
    D.Enter(12,D.Frame^);
    Exit;
  B462:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..67: Routine1;
    68..68: Routine2;
    77..93: Routine3;
    94..160: Routine4;
    163..208: Routine5;
    212..227: Routine6;
    228..232: Routine7;
    234..280: Routine9;
    285..311: Routine8;
    313..358: Routine11;
    360..424: Routine10;
    425..450: Routine12;
    452..462: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
