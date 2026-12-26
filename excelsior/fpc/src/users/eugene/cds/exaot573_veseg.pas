unit ExAot573_veSeg;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/veSeg.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init573(var Image: TCodeModule);
procedure Run573(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init573(var Image: TCodeModule);
  const DataBytes: array[0..67] of Byte = (
    118,101,83,101,103,0,0,0,76,5,0,0,141,0,0,0,164,0,0,0,4,1,0,0,194,1,0,0,28,4,0,0,
    6,5,0,0,53,5,0,0,39,1,0,0,60,0,0,0,109,0,0,0,215,0,0,0,147,1,0,0,160,1,0,0,
    173,1,0,0);

  begin with Image do begin
    Name := 'veSeg'; Path := Name+'.pas';
    Pool := 2; Procs := 15; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 10; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 572;
    Imports[2].Target := 853;
    Imports[3].Target := 857;
    Imports[4].Target := 55;
    Imports[5].Target := 556;
  end end;

procedure Run573(var PC: Integer; const D: TDirectContext);
  procedure Routine9;
  label B60, B108;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      60: goto B60;
      108: goto B108;
    else D.Trap('invalid continuation') end;
  B60:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.ExternalWord(D.Target(5),7);
    v5 := LongInt(Int64(v3) * (v4));
    v6 := SarLongInt(v5,2 and 31);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(5),5);
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.ExternalWord(D.Target(5),7);
    v11 := LongInt(Int64(v9) * (v10));
    v12 := SarLongInt(v11,3 and 31);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.ExternalWord(D.Target(5),4);
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.ExternalWord(D.Target(5),7);
    v17 := LongInt(Int64(v15) * (v16));
    v18 := SarLongInt(v17,2 and 31);
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.ExternalWord(D.Target(5),5);
    v21 := LongInt(Int64(v19) - (v20));
    v22 := D.ExternalWord(D.Target(5),7);
    v23 := LongInt(Int64(v21) * (v22));
    v24 := SarLongInt(v23,3 and 31);
    D.ResultWord(v6);
    D.ResultWord(v12);
    D.ResultWord(v18);
    D.ResultWord(v24);
    PC := 108;
    D.Invoke(D.Target(3),6);
    Exit;
  B108:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B109, B140;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      109: goto B109;
      140: goto B140;
    else D.Trap('invalid continuation') end;
  B109:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.ExternalWord(D.Target(5),4);
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.ExternalWord(D.Target(5),7);
    v8 := LongInt(Int64(v6) * (v7));
    v9 := SarLongInt(v8,2 and 31);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.ExternalWord(D.Target(5),5);
    v12 := LongInt(Int64(v10) - (v11));
    v13 := D.ExternalWord(D.Target(5),7);
    v14 := LongInt(Int64(v12) * (v13));
    v15 := SarLongInt(v14,3 and 31);
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 140;
    D.Invoke(D.Target(3),11);
    Exit;
  B140:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B141, B149;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      141: goto B141;
      149: goto B149;
    else D.Trap('invalid continuation') end;
  B141:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.ResultWord(7);
    PC := 149;
    D.Invoke(D.Target(1),14);
    Exit;
  B149:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+8)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+9)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B164, B178, B182, B187, B188;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      164: goto B164;
      178: goto B178;
      182: goto B182;
      187: goto B187;
      188: goto B188;
    else D.Trap('invalid continuation') end;
  B164:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(182); goto B182 end else begin D.Step(178); goto B178 end;
  B178:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B182:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(188); goto B188 end else begin D.Step(187); goto B187 end;
  B187:
    D.ReturnFrame();
    Exit;
  B188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v13)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    D.Words[D.Check(Int64(v16)+1)] := v19;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B215, B229, B237, B240, B242, B244, B252, B255, B259;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      215: goto B215;
      229: goto B229;
      237: goto B237;
      240: goto B240;
      242: goto B242;
      244: goto B244;
      252: goto B252;
      255: goto B255;
      259: goto B259;
    else D.Trap('invalid continuation') end;
  B215:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(255); goto B255 end else begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 240;
    D.Enter(11,D.Frame^);
    Exit;
  B240:
    v1 := D.Argument();
    if v1=0 then begin D.Step(244); goto B244 end else begin D.Step(242); goto B242 end;
  B242:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B244:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(237); goto B237 end else begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Global(2);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(255); goto B255 end;
  B255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 259;
    D.IndirectCall();
    Exit;
  B259:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B260, B275, B279, B282, B291, B292, B294;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      260: goto B260;
      275: goto B275;
      279: goto B279;
      282: goto B282;
      291: goto B291;
      292: goto B292;
      294: goto B294;
    else D.Trap('invalid continuation') end;
  B260:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Global(2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(294); goto B294 end else begin D.Step(275); goto B275 end;
  B275:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 282;
    D.Enter(11,D.Frame^);
    Exit;
  B282:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 = v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(292); goto B292 end end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Argument();
    if v1=0 then begin D.Step(279); goto B279 end else begin D.Step(294); goto B294 end;
  B294:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B295, B308, B312, B315, B316, B339, B352, B358, B376, B382, B387, B389, B393, B401;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      295: goto B295;
      308: goto B308;
      312: goto B312;
      315: goto B315;
      316: goto B316;
      339: goto B339;
      352: goto B352;
      358: goto B358;
      376: goto B376;
      382: goto B382;
      387: goto B387;
      389: goto B389;
      393: goto B393;
      401: goto B401;
    else D.Trap('invalid continuation') end;
  B295:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 308;
    D.Invoke(D.Target(1),1);
    Exit;
  B308:
    v1 := D.Argument();
    v2 := Ord(v1 <> 7);
    if v2=0 then begin D.Step(315); goto B315 end else begin D.Step(312); goto B312 end;
  B312:
    D.Trap('TRAP 72');
    Exit;
  B315:
    PC := 316;
    D.Enter(1,D.Frame^);
    Exit;
  B316:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(Int64(v4)+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    D.Words[D.Check(Int64(v7)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+9)];
    D.Words[D.Check(Int64(v10)+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := Ord(v14 <> 2147483520);
    if v15=0 then begin D.Step(376); goto B376 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(3) * (v5));
    v7 := LongInt(Int64(v6) + (3));
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 352;
    D.Invoke(D.Target(6),1);
    Exit;
  B352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 358;
    D.Invoke(D.Target(1),2);
    Exit;
  B358:
    v1 := D.ExternalAddress(D.Target(1),5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(3) * (v8));
    v10 := LongInt(Int64(3) + (v9));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v10);
    PC := 376;
    D.Invoke(D.Target(4),1);
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(401); goto B401 end else begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 389;
    D.Enter(8,D.Frame^);
    Exit;
  B389:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 393;
    D.Enter(2,D.Frame^);
    Exit;
  B393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(387); goto B387 end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B403, B412, B414;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      403: goto B403;
      412: goto B412;
      414: goto B414;
    else D.Trap('invalid continuation') end;
  B403:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(414); goto B414 end else begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B416, B425, B427;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      416: goto B416;
      425: goto B425;
      427: goto B427;
    else D.Trap('invalid continuation') end;
  B416:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(427); goto B427 end else begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B429;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      429: goto B429;
    else D.Trap('invalid continuation') end;
  B429:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(RolDWord(Cardinal(v3),16 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(RolDWord(Cardinal(v8),16 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v6)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B450, B466, B471, B472, B524, B533, B541, B576, B585, B594, B603, B625, B634, B638, B641, B644, B651, B658, B660, B663, B670, B677, B679, B682, B689, B697, B707, B722, B729, B747, B760, B769, B787, B797, B800, B807, B815, B825, B840, B847, B865, B883, B892, B910, B920, B961, B971, B982, B983, B993, B1006, B1017, B1037, B1051;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      450: goto B450;
      466: goto B466;
      471: goto B471;
      472: goto B472;
      524: goto B524;
      533: goto B533;
      541: goto B541;
      576: goto B576;
      585: goto B585;
      594: goto B594;
      603: goto B603;
      625: goto B625;
      634: goto B634;
      638: goto B638;
      641: goto B641;
      644: goto B644;
      651: goto B651;
      658: goto B658;
      660: goto B660;
      663: goto B663;
      670: goto B670;
      677: goto B677;
      679: goto B679;
      682: goto B682;
      689: goto B689;
      697: goto B697;
      707: goto B707;
      722: goto B722;
      729: goto B729;
      747: goto B747;
      760: goto B760;
      769: goto B769;
      787: goto B787;
      797: goto B797;
      800: goto B800;
      807: goto B807;
      815: goto B815;
      825: goto B825;
      840: goto B840;
      847: goto B847;
      865: goto B865;
      883: goto B883;
      892: goto B892;
      910: goto B910;
      920: goto B920;
      961: goto B961;
      971: goto B971;
      982: goto B982;
      983: goto B983;
      993: goto B993;
      1006: goto B1006;
      1017: goto B1017;
      1037: goto B1037;
      1051: goto B1051;
    else D.Trap('invalid continuation') end;
  B450:
    D.SaveValues();
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(472); goto B472 end else begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(472); goto B472 end else begin D.Step(471); goto B471 end;
  B471:
    D.ReturnFrame();
    Exit;
  B472:
    v1 := D.Check(D.Frame^+7);
    v2 := D.ExternalWord(D.Target(5),6);
    v3 := D.ExternalWord(D.Target(5),11);
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Check(D.Frame^+5);
    v7 := D.ExternalWord(D.Target(5),6);
    v8 := D.ExternalWord(D.Target(5),11);
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := LongInt(Int64(v7) - (v9));
    Dec(D.Words[D.Check(v6)],v10);
    v11 := D.Check(D.Frame^+6);
    v12 := D.ExternalWord(D.Target(5),8);
    v13 := D.ExternalWord(D.Target(5),11);
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := LongInt(Int64(v12) - (v14));
    Dec(D.Words[D.Check(v11)],v15);
    v16 := D.Check(D.Frame^+4);
    v17 := D.ExternalWord(D.Target(5),8);
    v18 := D.ExternalWord(D.Target(5),11);
    v19 := D.Words[D.Check(Int64(v18)+7)];
    v20 := LongInt(Int64(v17) - (v19));
    Dec(D.Words[D.Check(v16)],v20);
    v21 := D.ExternalWord(D.Target(5),11);
    v22 := D.Words[D.Check(Int64(v21)+5)];
    v23 := Ord(v22 = 2147483520);
    if v23=0 then begin D.Step(625); goto B625 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 533;
    D.Invoke(D.Target(6),1);
    Exit;
  B533:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 541;
    D.Invoke(D.Target(1),2);
    Exit;
  B541:
    v1 := D.ExternalAddress(D.Target(1),5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(5),11);
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    v4 := D.ExternalWord(D.Target(5),11);
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := LongInt(Int64(v5) + (3));
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.ExternalWord(D.Target(5),11);
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.ExternalWord(D.Target(5),11);
    v10 := D.Words[D.Check(Int64(v9)+7)];
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := D.ExternalWord(D.Target(5),11);
    D.ResultWord(v11);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 576;
    D.Enter(12,D.Frame^);
    Exit;
  B576:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.ExternalWord(D.Target(5),11);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 585;
    D.Enter(13,D.Frame^);
    Exit;
  B585:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    v4 := D.ExternalWord(D.Target(5),11);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 594;
    D.Enter(12,D.Frame^);
    Exit;
  B594:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(5),11);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 603;
    D.Enter(13,D.Frame^);
    Exit;
  B603:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    v4 := D.ExternalAddress(D.Target(5),6);
    v5 := D.ExternalWord(D.Target(5),11);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := LongInt(Int64(v6) - (v7));
    Inc(D.Words[D.Check(v4)],v8);
    v9 := D.ExternalAddress(D.Target(5),8);
    v10 := D.ExternalWord(D.Target(5),11);
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := LongInt(Int64(v11) - (v12));
    Inc(D.Words[D.Check(v9)],v13);
    begin D.Step(625); goto B625 end;
  B625:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    PC := 634;
    D.Invoke(D.Target(1),1);
    Exit;
  B634:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(641); goto B641 end else begin D.Step(638); goto B638 end;
  B638:
    D.Trap('TRAP 72');
    Exit;
  B641:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 644;
    D.Enter(13,D.Frame^);
    Exit;
  B644:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(660); goto B660 end else begin D.Step(651); goto B651 end;
  B651:
    v1 := D.ExternalWord(D.Target(5),11);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 658;
    D.Enter(13,D.Frame^);
    Exit;
  B658:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+8)] := v2;
    begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 663;
    D.Enter(13,D.Frame^);
    Exit;
  B663:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(679); goto B679 end else begin D.Step(670); goto B670 end;
  B670:
    v1 := D.ExternalWord(D.Target(5),11);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 677;
    D.Enter(13,D.Frame^);
    Exit;
  B677:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+9)] := v2;
    begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 682;
    D.Enter(12,D.Frame^);
    Exit;
  B682:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(797); goto B797 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 697;
    D.Enter(12,D.Frame^);
    Exit;
  B697:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.ExternalWord(D.Target(5),11);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 707;
    D.Enter(12,D.Frame^);
    Exit;
  B707:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.ExternalAddress(D.Target(5),6);
    v5 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.ExternalWord(D.Target(5),11);
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(747); goto B747 end else begin D.Step(722); goto B722 end;
  B722:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(729); goto B729 end;
  B729:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(729); goto B729 end else begin D.Step(747); goto B747 end;
  B747:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(797); goto B797 end else begin D.Step(760); goto B760 end;
  B760:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(787); goto B787 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Check(Int64(v7)+Int64(v8)*3);
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v10)],v11);
    begin D.Step(787); goto B787 end;
  B787:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(760); goto B760 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 800;
    D.Enter(12,D.Frame^);
    Exit;
  B800:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(920); goto B920 end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 815;
    D.Enter(12,D.Frame^);
    Exit;
  B815:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.ExternalWord(D.Target(5),11);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 825;
    D.Enter(12,D.Frame^);
    Exit;
  B825:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalAddress(D.Target(5),8);
    v5 := D.Words[D.Check(D.Frame^+13)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.ExternalWord(D.Target(5),11);
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(865); goto B865 end else begin D.Step(840); goto B840 end;
  B840:
    v1 := D.ExternalWord(D.Target(5),11);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (9));
    v6 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(847); goto B847 end else begin D.Step(865); goto B865 end;
  B865:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Cardinal(v1) shl (16 and 31));
    D.Words[D.Check(D.Frame^+13)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+16)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(920); goto B920 end else begin D.Step(883); goto B883 end;
  B883:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(910); goto B910 end else begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Check(Int64(v7)+Int64(v8)*3);
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v10)],v11);
    begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(883); goto B883 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Check(D.Frame^+7);
    v2 := D.ExternalWord(D.Target(5),11);
    v3 := D.Words[D.Check(Int64(v2)+6)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.Check(D.Frame^+5);
    v5 := D.ExternalWord(D.Target(5),11);
    v6 := D.Words[D.Check(Int64(v5)+6)];
    Dec(D.Words[D.Check(v4)],v6);
    v7 := D.Check(D.Frame^+6);
    v8 := D.ExternalWord(D.Target(5),11);
    v9 := D.Words[D.Check(Int64(v8)+7)];
    Dec(D.Words[D.Check(v7)],v9);
    v10 := D.Check(D.Frame^+4);
    v11 := D.ExternalWord(D.Target(5),11);
    v12 := D.Words[D.Check(Int64(v11)+7)];
    Dec(D.Words[D.Check(v10)],v12);
    D.Words[D.Check(D.Frame^+12)] := 0;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) - (1));
    D.Words[D.Check(D.Frame^+16)] := v15;
    v16 := Ord(v15 >= 0);
    if v16=0 then begin D.Step(993); goto B993 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(983); goto B983 end else begin D.Step(971); goto B971 end;
  B971:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 982;
    D.Enter(14,D.Frame^);
    Exit;
  B982:
    D.ReturnFrame();
    Exit;
  B983:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(961); goto B961 end else begin D.Step(993); goto B993 end;
  B993:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Int64(3) * (v4));
    v6 := LongInt(Int64(3) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 1006;
    D.Invoke(D.Target(6),1);
    Exit;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(3) * (v4));
    v6 := LongInt(Int64(3) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 1017;
    D.Invoke(D.Target(4),1);
    Exit;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.ExternalWord(D.Target(5),11);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Check(D.Frame^+9);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(3) * (v7));
    v9 := LongInt(Int64(3) + (v8));
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 1037;
    D.Invoke(D.Target(6),3);
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Check(Int64(v2)+Int64(v5)*3);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1051;
    D.Enter(14,D.Frame^);
    Exit;
  B1051:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1052, B1067, B1068, B1085, B1086, B1106, B1107, B1124, B1125, B1145, B1146, B1158, B1167, B1276, B1285;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58: LongInt;
  begin
    case PC of
      1052: goto B1052;
      1067: goto B1067;
      1068: goto B1068;
      1085: goto B1085;
      1086: goto B1086;
      1106: goto B1106;
      1107: goto B1107;
      1124: goto B1124;
      1125: goto B1125;
      1145: goto B1145;
      1146: goto B1146;
      1158: goto B1158;
      1167: goto B1167;
      1276: goto B1276;
      1285: goto B1285;
    else D.Trap('invalid continuation') end;
  B1052:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1068); goto B1068 end else begin D.Step(1067); goto B1067 end;
  B1067:
    D.ReturnFrame();
    Exit;
  B1068:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.ExternalWord(D.Target(5),7);
    v5 := LongInt(Int64(v3) * (v4));
    v6 := SarLongInt(v5,2 and 31);
    v7 := D.ExternalWord(D.Target(3),15);
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1086); goto B1086 end else begin D.Step(1085); goto B1085 end;
  B1085:
    D.ReturnFrame();
    Exit;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(5),4);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.ExternalWord(D.Target(5),7);
    v8 := LongInt(Int64(v6) * (v7));
    v9 := SarLongInt(v8,2 and 31);
    v10 := D.ExternalWord(D.Target(3),14);
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1106); goto B1106 end;
  B1106:
    D.ReturnFrame();
    Exit;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.ExternalWord(D.Target(5),7);
    v5 := LongInt(Int64(v3) * (v4));
    v6 := SarLongInt(v5,3 and 31);
    v7 := D.ExternalWord(D.Target(3),16);
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1125); goto B1125 end else begin D.Step(1124); goto B1124 end;
  B1124:
    D.ReturnFrame();
    Exit;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.ExternalWord(D.Target(5),7);
    v8 := LongInt(Int64(v6) * (v7));
    v9 := SarLongInt(v8,3 and 31);
    v10 := D.ExternalWord(D.Target(3),17);
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(1146); goto B1146 end else begin D.Step(1145); goto B1145 end;
  B1145:
    D.ReturnFrame();
    Exit;
  B1146:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1285); goto B1285 end else begin D.Step(1158); goto B1158 end;
  B1158:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=0 then begin D.Step(1276); goto B1276 end else begin D.Step(1167); goto B1167 end;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := v5 and (65535);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) + (3));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Check(Int64(v8)+Int64(v9)*3);
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(RorDWord(Cardinal(v11),16 and 31));
    v13 := v12 and (65535);
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Int64(v14) + (3));
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Check(Int64(v15)+Int64(v16)*3);
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := v18 and (65535);
    D.Words[D.Check(D.Frame^+9)] := v19;
    v20 := D.Words[D.Check(D.Frame^+12)];
    v21 := LongInt(Int64(v20) + (3));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Check(Int64(v21)+Int64(v22)*3);
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := LongInt(RorDWord(Cardinal(v24),16 and 31));
    v26 := v25 and (65535);
    D.Words[D.Check(D.Frame^+11)] := v26;
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := D.Words[D.Check(D.Frame^+8)];
    v29 := LongInt(Int64(v27) + (v28));
    v30 := D.ExternalWord(D.Target(5),4);
    v31 := LongInt(Int64(v29) - (v30));
    v32 := D.ExternalWord(D.Target(5),7);
    v33 := LongInt(Int64(v31) * (v32));
    v34 := SarLongInt(v33,2 and 31);
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := D.Words[D.Check(D.Frame^+10)];
    v37 := LongInt(Int64(v35) + (v36));
    v38 := D.ExternalWord(D.Target(5),5);
    v39 := LongInt(Int64(v37) - (v38));
    v40 := D.ExternalWord(D.Target(5),7);
    v41 := LongInt(Int64(v39) * (v40));
    v42 := SarLongInt(v41,3 and 31);
    v43 := D.Words[D.Check(D.Frame^+5)];
    v44 := D.Words[D.Check(D.Frame^+9)];
    v45 := LongInt(Int64(v43) + (v44));
    v46 := D.ExternalWord(D.Target(5),4);
    v47 := LongInt(Int64(v45) - (v46));
    v48 := D.ExternalWord(D.Target(5),7);
    v49 := LongInt(Int64(v47) * (v48));
    v50 := SarLongInt(v49,2 and 31);
    v51 := D.Words[D.Check(D.Frame^+4)];
    v52 := D.Words[D.Check(D.Frame^+11)];
    v53 := LongInt(Int64(v51) + (v52));
    v54 := D.ExternalWord(D.Target(5),5);
    v55 := LongInt(Int64(v53) - (v54));
    v56 := D.ExternalWord(D.Target(5),7);
    v57 := LongInt(Int64(v55) * (v56));
    v58 := SarLongInt(v57,3 and 31);
    D.ResultWord(v34);
    D.ResultWord(v42);
    D.ResultWord(v50);
    D.ResultWord(v58);
    PC := 1276;
    D.Invoke(D.Target(3),6);
    Exit;
  B1276:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1285); goto B1285 end;
  B1285:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1286, B1294, B1295, B1297, B1302, B1312, B1324, B1332;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1286: goto B1286;
      1294: goto B1294;
      1295: goto B1295;
      1297: goto B1297;
      1302: goto B1302;
      1312: goto B1312;
      1324: goto B1324;
      1332: goto B1332;
    else D.Trap('invalid continuation') end;
  B1286:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1295); goto B1295 end else begin D.Step(1294); goto B1294 end;
  B1294:
    D.ReturnFrame();
    Exit;
  B1295:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1297); goto B1297 end;
  B1297:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1302); goto B1302 end;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v6) + (v8));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 1312;
    D.Enter(5,D.Frame^);
    Exit;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := LongInt(Int64(v8) + (v10));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    PC := 1324;
    D.Enter(6,D.Frame^);
    Exit;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1332); goto B1332 end;
  B1332:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1333, B1339, B1340, B1345, B1349, B1355;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1333: goto B1333;
      1339: goto B1339;
      1340: goto B1340;
      1345: goto B1345;
      1349: goto B1349;
      1355: goto B1355;
    else D.Trap('invalid continuation') end;
  B1333:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1339); goto B1339 end;
  B1339:
    D.ReturnFrame();
    Exit;
  B1340:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1355); goto B1355 end else begin D.Step(1345); goto B1345 end;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1349;
    D.Enter(5,D.Frame^);
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1355;
    D.Enter(6,D.Frame^);
    Exit;
  B1355:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1356;
  begin
    case PC of
      1356: goto B1356;
    else D.Trap('invalid continuation') end;
  B1356:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..108: Routine9;
    109..140: Routine10;
    141..149: Routine1;
    164..188: Routine2;
    215..259: Routine11;
    260..294: Routine3;
    295..401: Routine8;
    403..414: Routine12;
    416..427: Routine13;
    429..429: Routine14;
    450..1051: Routine4;
    1052..1285: Routine5;
    1286..1332: Routine6;
    1333..1355: Routine7;
    1356..1356: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
