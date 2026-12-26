unit ExAot139_ip;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/ip.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init139(var Image: TCodeModule);
procedure Run139(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init139(var Image: TCodeModule);
  const DataBytes: array[0..219] of Byte = (
    105,112,0,0,97,114,99,48,0,0,0,0,59,14,0,0,96,3,0,0,235,4,0,0,137,5,0,0,200,5,0,0,
    68,8,0,0,137,6,0,0,213,7,0,0,168,0,0,0,120,1,0,0,28,1,0,0,71,1,0,0,148,1,0,0,
    215,1,0,0,253,2,0,0,55,3,0,0,196,4,0,0,193,3,0,0,105,4,0,0,133,5,0,0,135,5,0,0,
    251,5,0,0,224,8,0,0,86,11,0,0,33,6,0,0,89,6,0,0,121,8,0,0,160,8,0,0,178,8,0,0,
    195,8,0,0,32,9,0,0,54,9,0,0,35,10,0,0,90,10,0,0,139,10,0,0,186,10,0,0,208,10,0,0,
    234,10,0,0,79,11,0,0,25,13,0,0,36,13,0,0,17,14,0,0,22,0,0,0,0,1,0,0,15,0,0,0,
    4,0,0,0,14,0,0,0,4,0,0,0,7,0,0,0,4,0,0,0,4,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'ip'; Path := Name+'.pas';
    Pool := 3; Procs := 42; Code := Procs;
    Multi := 5; Extra := 272;
    Globals := 29; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 56;
    Imports[2].Target := 0;
    Imports[3].Target := 142;
    Imports[4].Target := 141;
  end end;

procedure Run139(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B168, B232, B260;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      168: goto B168;
      232: goto B232;
      260: goto B260;
    else D.Trap('invalid continuation') end;
  B168:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+(0))];
    v6 := D.Words[D.Global(3)];
    v7 := v5 and (v6);
    v8 := LongInt(Int64(0) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+(0))];
    v11 := LongInt(RorDWord(Cardinal(v10),16 and 31));
    v12 := D.Words[D.Global(3)];
    v13 := v11 and (v12);
    v14 := LongInt(Int64(v8) + (v13));
    D.Words[D.Check(D.Frame^+8)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+(1))];
    v17 := D.Words[D.Global(3)];
    v18 := v16 and (v17);
    v19 := LongInt(Int64(v14) + (v18));
    D.Words[D.Check(D.Frame^+8)] := v19;
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+(1))];
    v22 := LongInt(RorDWord(Cardinal(v21),16 and 31));
    v23 := D.Words[D.Global(3)];
    v24 := v22 and (v23);
    v25 := LongInt(Int64(v19) + (v24));
    D.Words[D.Check(D.Frame^+8)] := v25;
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(Int64(v26)+(2))];
    v28 := D.Words[D.Global(3)];
    v29 := v27 and (v28);
    v30 := LongInt(Int64(v25) + (v29));
    D.Words[D.Check(D.Frame^+8)] := v30;
    D.Words[D.Check(D.Frame^+7)] := 3;
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := LongInt(Int64(v31) - (1));
    D.Words[D.Check(D.Frame^+10)] := v32;
    v33 := Ord(v32 >= 3);
    if v33=0 then begin D.Step(260); goto B260 end else begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(3)];
    v7 := v5 and (v6);
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(RorDWord(Cardinal(v9),16 and 31));
    v11 := D.Words[D.Global(3)];
    v12 := v10 and (v11);
    v13 := LongInt(Int64(v8) + (v12));
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(232); goto B232 end else begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(3)];
    v3 := v1 and (v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(RorDWord(Cardinal(v4),16 and 31));
    v6 := D.Words[D.Global(3)];
    v7 := v5 and (v6);
    v8 := LongInt(Int64(v3) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Global(3)];
    v10 := v8 and (v9);
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := LongInt(RorDWord(Cardinal(v11),16 and 31));
    v13 := D.Words[D.Global(3)];
    v14 := v12 and (v13);
    v15 := LongInt(Int64(v10) + (v14));
    D.Words[D.Check(D.Frame^+8)] := v15;
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B284, B296, B298, B301, B308, B313, B315, B325;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      284: goto B284;
      296: goto B296;
      298: goto B298;
      301: goto B301;
      308: goto B308;
      313: goto B313;
      315: goto B315;
      325: goto B325;
    else D.Trap('invalid continuation') end;
  B284:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(298); goto B298 end else begin D.Step(296); goto B296 end;
  B296:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B298:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(301); goto B301 end;
  B301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(315); goto B315 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 313;
    D.Invoke(D.Target(1),20);
    Exit;
  B313:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B315:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(301); goto B301 end else begin D.Step(325); goto B325 end;
  B325:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B327, B343, B346, B348, B355, B361, B364, B373;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      327: goto B327;
      343: goto B343;
      346: goto B346;
      348: goto B348;
      355: goto B355;
      361: goto B361;
      364: goto B364;
      373: goto B373;
    else D.Trap('invalid continuation') end;
  B327:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.Words[D.Global(13)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(346); goto B346 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B346:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(348); goto B348 end;
  B348:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(364); goto B364 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Global(13);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 361;
    D.Invoke(D.Target(1),20);
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B364:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(348); goto B348 end else begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B376, B381, B383, B387, B389, B393, B394, B398, B403;
  var v1, v2: LongInt;
  begin
    case PC of
      376: goto B376;
      381: goto B381;
      383: goto B383;
      387: goto B387;
      389: goto B389;
      393: goto B393;
      394: goto B394;
      398: goto B398;
      403: goto B403;
    else D.Trap('invalid continuation') end;
  B376:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v2);
    PC := 381;
    D.Invoke(D.Target(3),15);
    Exit;
  B381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 383;
    D.Enter(11,D.Frame^);
    Exit;
  B383:
    v1 := D.Global(17);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 387;
    D.Enter(10,D.Frame^);
    Exit;
  B387:
    v1 := D.Argument();
    if v1=0 then begin D.Step(394); goto B394 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 393;
    D.Invoke(D.Target(3),12);
    Exit;
  B393:
    D.ReturnFrame();
    Exit;
  B394:
    v1 := D.Global(18);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 398;
    D.Enter(10,D.Frame^);
    Exit;
  B398:
    v1 := D.Argument();
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v2);
    PC := 403;
    D.Invoke(D.Target(3),12);
    Exit;
  B403:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B404, B416, B419, B424, B426, B427, B434, B438, B458, B464, B468;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      404: goto B404;
      416: goto B416;
      419: goto B419;
      424: goto B424;
      426: goto B426;
      427: goto B427;
      434: goto B434;
      438: goto B438;
      458: goto B458;
      464: goto B464;
      468: goto B468;
    else D.Trap('invalid continuation') end;
  B404:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(419); goto B419 end else begin D.Step(416); goto B416 end;
  B416:
    D.Trap('TRAP 72');
    Exit;
  B419:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(427); goto B427 end else begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 426;
    D.Enter(9,D.Frame^);
    Exit;
  B426:
    D.ReturnFrame();
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(438); goto B438 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Mask^;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v6 := D.Global(6);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 458;
    D.Invoke(D.Target(1),18);
    Exit;
  B458:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(468); goto B468 end else begin D.Step(464); goto B464 end;
  B464:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 468;
    D.Invoke(D.Target(3),12);
    Exit;
  B468:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B471, B487, B549, B561, B564, B573, B595, B627, B666, B701, B740;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      471: goto B471;
      487: goto B487;
      549: goto B549;
      561: goto B561;
      564: goto B564;
      573: goto B573;
      595: goto B595;
      627: goto B627;
      666: goto B666;
      701: goto B701;
      740: goto B740;
    else D.Trap('invalid continuation') end;
  B471:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(549); goto B549 end else begin D.Step(487); goto B487 end;
  B487:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+27)];
    v5 := v4 and (255);
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := v7 and (255);
    v9 := LongInt(Cardinal(v8) shl (8 and 31));
    v10 := LongInt(Int64(v5) + (v9));
    D.Words[D.Check(Int64(v2)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := LongInt(Int64(v11) + (9));
    v13 := D.Words[D.Check(D.Frame^+8)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+31)];
    D.Words[D.Check(Int64(v12)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    if v15=$7FFFFF80 then D.Trap('NIL');
    v16 := LongInt(Int64(v15) + (9));
    v17 := D.Words[D.Check(D.Frame^+8)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+20)];
    D.Words[D.Check(Int64(v16)+4)] := v18;
    v19 := D.Words[D.Check(D.Frame^+7)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v19)+8)] := 20;
    v20 := D.Words[D.Check(D.Frame^+7)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v20)+2)] := 0;
    v21 := D.Words[D.Check(D.Frame^+7)];
    if v21=$7FFFFF80 then D.Trap('NIL');
    v22 := LongInt(Int64(v21) + (4));
    v23 := D.Words[D.Check(D.Frame^+8)];
    if v23=$7FFFFF80 then D.Trap('NIL');
    v24 := D.Check(Int64(v23)+21);
    D.ForwardWords(v22,v24,4);
    v25 := D.Words[D.Check(D.Frame^+7)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v25)+1)] := v26;
    begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+25)];
    v6 := Ord(v3 >= v5);
    if v6=0 then begin D.Step(564); goto B564 end else begin D.Step(561); goto B561 end;
  B561:
    D.Trap('TRAP 72');
    Exit;
  B564:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(595); goto B595 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Check(Int64(v3)+21);
    D.ForwardWords(v2,v4,4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 595;
    D.Invoke(D.Target(1),3);
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (20));
    v4 := SarLongInt(v3,3 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := LongInt(Int64(v7) + (5));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    Inc(D.Words[D.Check(v8)],v10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := D.Words[D.Check(D.Frame^+8)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+25)];
    v16 := Ord(v13 >= v15);
    if v16=0 then begin D.Step(666); goto B666 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+25)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v3)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (9));
    v11 := D.Words[D.Check(D.Frame^+8)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+30)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(RolDWord(Cardinal(v13),19 and 31));
    v15 := v14 and (-524288);
    v16 := v12 or (v15);
    D.Words[D.Check(Int64(v10)+1)] := v16;
    begin D.Step(701); goto B701 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+30)];
    v5 := v4 or (262144);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(RolDWord(Cardinal(v6),19 and 31));
    v8 := v7 and (-524288);
    v9 := v5 or (v8);
    D.Words[D.Check(Int64(v2)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Cardinal(v11) shl (3 and 31));
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+0)] := 0;
    begin D.Step(701); goto B701 end;
  B701:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v4)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Global(3)];
    v14 := v12 and (v13);
    v15 := LongInt(RolDWord(Cardinal(v14),16 and 31));
    v16 := 84 or (v15);
    D.Words[D.Check(Int64(v10)+0)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := LongInt(Int64(v17) + (9));
    v19 := D.Words[D.Check(D.Frame^+7)];
    if v19=$7FFFFF80 then D.Trap('NIL');
    v20 := D.Words[D.Check(Int64(v19)+8)];
    v21 := SarLongInt(v20,2 and 31);
    D.ResultWord(v18);
    D.ResultWord(14);
    D.ResultWord(v21);
    PC := 740;
    D.Enter(8,D.Frame^);
    Exit;
  B740:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (9));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := LongInt(Int64(v4) + (9));
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Global(3)];
    v8 := v6 and (v7);
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Global(3)];
    v11 := v9 and (v10);
    v12 := LongInt(RolDWord(Cardinal(v11),16 and 31));
    v13 := v8 or (v12);
    D.Words[D.Check(Int64(v3)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v14)+2)] := v15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B765, B783, B801, B808, B817;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      765: goto B765;
      783: goto B783;
      801: goto B801;
      808: goto B808;
      817: goto B817;
    else D.Trap('invalid continuation') end;
  B765:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (9));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v9);
    PC := 783;
    D.Invoke(D.Target(1),1);
    Exit;
  B783:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := LongInt(Int64(v6) + (4));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 801;
    D.Invoke(D.Target(1),2);
    Exit;
  B801:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(817); goto B817 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B817:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B823, B827, B833, B838, B842, B844, B851, B862;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      823: goto B823;
      827: goto B827;
      833: goto B833;
      838: goto B838;
      842: goto B842;
      844: goto B844;
      851: goto B851;
      862: goto B862;
    else D.Trap('invalid continuation') end;
  B823:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(844); goto B844 end else begin D.Step(838); goto B838 end;
  B838:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 842;
    D.Invoke(D.Target(3),15);
    Exit;
  B842:
    begin D.Step(833); goto B833 end;
  B844:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Global(6);
    D.ResultWord(v2);
    PC := 851;
    D.Invoke(D.Target(1),19);
    Exit;
  B851:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+29)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v5);
    PC := 862;
    D.IndirectCall();
    Exit;
  B862:
    begin D.Step(827); goto B827 end;
  end;
  procedure Routine1;
  label B864, B879, B899, B909, B928, B938, B957, B959;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      864: goto B864;
      879: goto B879;
      899: goto B899;
      909: goto B909;
      928: goto B928;
      938: goto B938;
      957: goto B957;
      959: goto B959;
    else D.Trap('invalid continuation') end;
  B864:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v6 := v4 and (v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(899); goto B899 end else begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(RorDWord(Cardinal(v2),24 and 31));
    v4 := v3 and (127);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := v6 and (16777215);
    D.Words[D.Check(Int64(v5)+0)] := v7;
    begin D.Step(959); goto B959 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (1073741824);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(928); goto B928 end else begin D.Step(909); goto B909 end;
  B909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    v4 := v3 and (16383);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := v6 and (65535);
    D.Words[D.Check(Int64(v5)+0)] := v7;
    begin D.Step(959); goto B959 end;
  B928:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (536870912);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(957); goto B957 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (2097151);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := v6 and (255);
    D.Words[D.Check(Int64(v5)+0)] := v7;
    begin D.Step(959); goto B959 end;
  B957:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B959:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B961, B975, B981, B984, B995, B1009, B1023, B1032, B1041, B1051, B1052, B1058, B1061, B1072, B1086, B1100, B1109, B1118, B1128;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      961: goto B961;
      975: goto B975;
      981: goto B981;
      984: goto B984;
      995: goto B995;
      1009: goto B1009;
      1023: goto B1023;
      1032: goto B1032;
      1041: goto B1041;
      1051: goto B1051;
      1052: goto B1052;
      1058: goto B1058;
      1061: goto B1061;
      1072: goto B1072;
      1086: goto B1086;
      1100: goto B1100;
      1109: goto B1109;
      1118: goto B1118;
      1128: goto B1128;
    else D.Trap('invalid continuation') end;
  B961:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(20)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1052); goto B1052 end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1128); goto B1128 end else begin D.Step(981); goto B981 end;
  B981:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(984); goto B984 end;
  B984:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1041); goto B1041 end else begin D.Step(995); goto B995 end;
  B995:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v8 <= v9);
    if v10=0 then begin D.Step(1032); goto B1032 end else begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := Ord(v1 <= v9);
    if v10=0 then begin D.Step(1032); goto B1032 end else begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(995); goto B995 end else begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(984); goto B984 end else begin D.Step(1051); goto B1051 end;
  B1051:
    D.ReturnFrame();
    Exit;
  B1052:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Words[D.Global(18)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1061); goto B1061 end;
  B1061:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v8 <= v9);
    if v10=0 then begin D.Step(1109); goto B1109 end else begin D.Step(1086); goto B1086 end;
  B1086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := Ord(v1 <= v9);
    if v10=0 then begin D.Step(1109); goto B1109 end else begin D.Step(1100); goto B1100 end;
  B1100:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1109:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1072); goto B1072 end else begin D.Step(1118); goto B1118 end;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1061); goto B1061 end else begin D.Step(1128); goto B1128 end;
  B1128:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1129, B1145, B1146, B1149, B1160, B1174, B1188, B1199, B1200, B1209, B1219;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1129: goto B1129;
      1145: goto B1145;
      1146: goto B1146;
      1149: goto B1149;
      1160: goto B1160;
      1174: goto B1174;
      1188: goto B1188;
      1199: goto B1199;
      1200: goto B1200;
      1209: goto B1209;
      1219: goto B1219;
    else D.Trap('invalid continuation') end;
  B1129:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Global(19)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1146); goto B1146 end else begin D.Step(1145); goto B1145 end;
  B1145:
    D.ReturnFrame();
    Exit;
  B1146:
    v1 := D.Words[D.Global(19)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1149); goto B1149 end;
  B1149:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v3) + (v3));
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v8 <= v9);
    if v10=0 then begin D.Step(1200); goto B1200 end else begin D.Step(1174); goto B1174 end;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := LongInt(Int64(v4) + (v4));
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := Ord(v1 <= v9);
    if v10=0 then begin D.Step(1200); goto B1200 end else begin D.Step(1188); goto B1188 end;
  B1188:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1199;
    D.Enter(17,v7);
    Exit;
  B1199:
    D.ReturnFrame();
    Exit;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1160); goto B1160 end else begin D.Step(1209); goto B1209 end;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1149); goto B1149 end else begin D.Step(1219); goto B1219 end;
  B1219:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1220, B1236, B1239, B1240, B1246, B1252, B1253, B1258;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1220: goto B1220;
      1236: goto B1236;
      1239: goto B1239;
      1240: goto B1240;
      1246: goto B1246;
      1252: goto B1252;
      1253: goto B1253;
      1258: goto B1258;
    else D.Trap('invalid continuation') end;
  B1220:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(D.Frame^+8);
    v7 := D.Check(D.Frame^+7);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1236;
    D.Enter(1,D.Frame^);
    Exit;
  B1236:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1240); goto B1240 end else begin D.Step(1239); goto B1239 end;
  B1239:
    D.ReturnFrame();
    Exit;
  B1240:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1246;
    D.Enter(17,D.Frame^);
    Exit;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1253); goto B1253 end else begin D.Step(1252); goto B1252 end;
  B1252:
    D.ReturnFrame();
    Exit;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1258;
    D.Enter(18,D.Frame^);
    Exit;
  B1258:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1259, B1273, B1280, B1287, B1294, B1303, B1305, B1312, B1322, B1327, B1331, B1338, B1400, B1404, B1407, B1411;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1259: goto B1259;
      1273: goto B1273;
      1280: goto B1280;
      1287: goto B1287;
      1294: goto B1294;
      1303: goto B1303;
      1305: goto B1305;
      1312: goto B1312;
      1322: goto B1322;
      1327: goto B1327;
      1331: goto B1331;
      1338: goto B1338;
      1400: goto B1400;
      1404: goto B1404;
      1407: goto B1407;
      1411: goto B1411;
    else D.Trap('invalid continuation') end;
  B1259:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(2)];
    v4 := -(1);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1280); goto B1280 end else begin D.Step(1273); goto B1273 end;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 144;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+25)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(1294); goto B1294 end else begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 132;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v2 := -(1);
    v3 := D.Words[D.Global(14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1303;
    D.Invoke(D.Target(3),16);
    Exit;
  B1303:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1312); goto B1312 end else begin D.Step(1305); goto B1305 end;
  B1305:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 134;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B1312:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1322;
    D.Enter(16,D.Frame^);
    Exit;
  B1322:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1338); goto B1338 end else begin D.Step(1327); goto B1327 end;
  B1327:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 1331;
    D.Invoke(D.Target(3),12);
    Exit;
  B1331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 143;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+31)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+30)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := v9 and (65535);
    D.Words[D.Check(Int64(v6)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (6));
    D.Words[D.Check(D.Frame^+8)] := v12;
    D.Words[D.Check(Int64(v12)+5)] := 0;
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v13)+4)] := 240;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+28)];
    D.Words[D.Check(Int64(v14)+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+13)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v19)+2)] := 240;
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v20)+0)] := 0;
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := LongInt(Int64(v22) + (6));
    D.Words[D.Check(Int64(v21)+3)] := v23;
    v24 := D.Words[D.Check(D.Frame^+6)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    v25 := D.Words[D.Check(Int64(v24)+25)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(Int64(v25)+0)];
    D.Store(v26);
    v27 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v27);
    PC := 1400;
    D.IndirectCall();
    Exit;
  B1400:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1407); goto B1407 end else begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 1411;
    D.Invoke(D.Target(3),12);
    Exit;
  B1411:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1413;
  var v1: LongInt;
  begin
    case PC of
      1413: goto B1413;
    else D.Trap('invalid continuation') end;
  B1413:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1415;
  var v1: LongInt;
  begin
    case PC of
      1415: goto B1415;
    else D.Trap('invalid continuation') end;
  B1415:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1417, B1426, B1430, B1432, B1435, B1441, B1443, B1446, B1459, B1463, B1466, B1478;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1417: goto B1417;
      1426: goto B1426;
      1430: goto B1430;
      1432: goto B1432;
      1435: goto B1435;
      1441: goto B1441;
      1443: goto B1443;
      1446: goto B1446;
      1459: goto B1459;
      1463: goto B1463;
      1466: goto B1466;
      1478: goto B1478;
    else D.Trap('invalid continuation') end;
  B1417:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1430); goto B1430 end end else begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    D.ResultWord(v2);
    begin D.Step(1430); goto B1430 end;
  B1430:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1435); goto B1435 end else begin D.Step(1432); goto B1432 end;
  B1432:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1435:
    v1 := -(1);
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1441;
    D.Invoke(D.Target(3),16);
    Exit;
  B1441:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1446); goto B1446 end else begin D.Step(1443); goto B1443 end;
  B1443:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B1446:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Token(0,20);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1466); goto B1466 end else begin D.Step(1459); goto B1459 end;
  B1459:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 1463;
    D.Invoke(D.Target(3),12);
    Exit;
  B1463:
    D.ResultWord(141);
    D.ReturnFrame();
    Exit;
  B1466:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(14)];
    D.ResultWord(v4);
    PC := 1478;
    D.Invoke(D.Target(3),12);
    Exit;
  B1478:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1480, B1487, B1490, B1495, B1499, B1501, B1504, B1510, B1512, B1515, B1529;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1480: goto B1480;
      1487: goto B1487;
      1490: goto B1490;
      1495: goto B1495;
      1499: goto B1499;
      1501: goto B1501;
      1504: goto B1504;
      1510: goto B1510;
      1512: goto B1512;
      1515: goto B1515;
      1529: goto B1529;
    else D.Trap('invalid continuation') end;
  B1480:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1490); goto B1490 end else begin D.Step(1487); goto B1487 end;
  B1487:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1499); goto B1499 end end else begin D.Step(1495); goto B1495 end;
  B1495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 255);
    D.ResultWord(v2);
    begin D.Step(1499); goto B1499 end;
  B1499:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1501); goto B1501 end;
  B1501:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1504:
    v1 := -(1);
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1510;
    D.Invoke(D.Target(3),16);
    Exit;
  B1510:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1515); goto B1515 end else begin D.Step(1512); goto B1512 end;
  B1512:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B1515:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Token(0,20);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(14)];
    D.ResultWord(v4);
    PC := 1529;
    D.Invoke(D.Target(3),12);
    Exit;
  B1529:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1531, B1543, B1545, B1547, B1556, B1558, B1567;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1531: goto B1531;
      1543: goto B1543;
      1545: goto B1545;
      1547: goto B1547;
      1556: goto B1556;
      1558: goto B1558;
      1567: goto B1567;
    else D.Trap('invalid continuation') end;
  B1531:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1545); goto B1545 end else begin D.Step(1543); goto B1543 end;
  B1543:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1558); goto B1558 end else begin D.Step(1556); goto B1556 end;
  B1556:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1558:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1547); goto B1547 end else begin D.Step(1567); goto B1567 end;
  B1567:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1569, B1620;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1569: goto B1569;
      1620: goto B1620;
    else D.Trap('invalid continuation') end;
  B1569:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := 240;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Token(0,22);
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Token(0,23);
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Token(0,14);
    D.Words[D.Check(Int64(v8)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Token(0,13);
    D.Words[D.Check(Int64(v10)+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Token(0,12);
    D.Words[D.Check(Int64(v12)+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+8)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(Int64(v17)+25)];
    if v18=$7FFFFF80 then D.Trap('NIL');
    v19 := D.Words[D.Check(Int64(v18)+0)];
    D.ResultWord(v16);
    D.SaveValues();
    D.Store(v19);
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v20);
    PC := 1620;
    D.IndirectCall();
    Exit;
  B1620:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1625, B1638, B1651, B1661, B1668, B1672;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1625: goto B1625;
      1638: goto B1638;
      1651: goto B1651;
      1661: goto B1661;
      1668: goto B1668;
      1672: goto B1672;
    else D.Trap('invalid continuation') end;
  B1625:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (4));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1638;
    D.Invoke(D.Target(1),6);
    Exit;
  B1638:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (2));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 1651;
    D.Invoke(D.Target(1),6);
    Exit;
  B1651:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (6));
    D.ResultWord(v3);
    D.ResultWord(30);
    PC := 1661;
    D.Invoke(D.Target(1),5);
    Exit;
  B1661:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 1668;
    D.Invoke(D.Target(1),5);
    Exit;
  B1668:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 1672;
    D.Invoke(D.Target(3),12);
    Exit;
  B1672:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1673, B1684, B1687, B1692, B1695, B1700, B1703, B1709, B1711, B1714, B1720, B1725, B1729, B1732, B1769, B1776, B1778, B1781, B1799, B1806, B1808, B1811, B1829, B1836, B1838, B1841, B1893, B1897, B1899, B1902, B1912, B1916, B1918, B1921, B1961, B1965, B1967, B1969, B1974, B1978, B1980, B1982, B1985, B1991, B1993, B1999, B2003;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1673: goto B1673;
      1684: goto B1684;
      1687: goto B1687;
      1692: goto B1692;
      1695: goto B1695;
      1700: goto B1700;
      1703: goto B1703;
      1709: goto B1709;
      1711: goto B1711;
      1714: goto B1714;
      1720: goto B1720;
      1725: goto B1725;
      1729: goto B1729;
      1732: goto B1732;
      1769: goto B1769;
      1776: goto B1776;
      1778: goto B1778;
      1781: goto B1781;
      1799: goto B1799;
      1806: goto B1806;
      1808: goto B1808;
      1811: goto B1811;
      1829: goto B1829;
      1836: goto B1836;
      1838: goto B1838;
      1841: goto B1841;
      1893: goto B1893;
      1897: goto B1897;
      1899: goto B1899;
      1902: goto B1902;
      1912: goto B1912;
      1916: goto B1916;
      1918: goto B1918;
      1921: goto B1921;
      1961: goto B1961;
      1965: goto B1965;
      1967: goto B1967;
      1969: goto B1969;
      1974: goto B1974;
      1978: goto B1978;
      1980: goto B1980;
      1982: goto B1982;
      1985: goto B1985;
      1991: goto B1991;
      1993: goto B1993;
      1999: goto B1999;
      2003: goto B2003;
    else D.Trap('invalid continuation') end;
  B1673:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1684); goto B1684 end;
  B1684:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1692); goto B1692 end;
  B1692:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1703); goto B1703 end else begin D.Step(1700); goto B1700 end;
  B1700:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1703:
    v1 := -(1);
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1709;
    D.Invoke(D.Target(3),16);
    Exit;
  B1709:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1714); goto B1714 end else begin D.Step(1711); goto B1711 end;
  B1711:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B1714:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1720;
    D.Invoke(D.Target(1),4);
    Exit;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1732); goto B1732 end else begin D.Step(1725); goto B1725 end;
  B1725:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 1729;
    D.Invoke(D.Target(3),12);
    Exit;
  B1729:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+9)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := LongInt(Int64(v5) + (2));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+9)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := LongInt(Int64(v9) + (6));
    D.ResultWord(v10);
    D.ResultWord(30);
    PC := 1769;
    D.Invoke(D.Target(1),4);
    Exit;
  B1769:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1781); goto B1781 end else begin D.Step(1776); goto B1776 end;
  B1776:
    PC := 1778;
    D.Enter(25,D.Frame^);
    Exit;
  B1778:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 1799;
    D.Invoke(D.Target(1),6);
    Exit;
  B1799:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1811); goto B1811 end else begin D.Step(1806); goto B1806 end;
  B1806:
    PC := 1808;
    D.Enter(25,D.Frame^);
    Exit;
  B1808:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (2));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(8);
    PC := 1829;
    D.Invoke(D.Target(1),6);
    Exit;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1841); goto B1841 end else begin D.Step(1836); goto B1836 end;
  B1836:
    PC := 1838;
    D.Enter(25,D.Frame^);
    Exit;
  B1838:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B1841:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v1)+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>v3) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (4));
    v7 := SarLongInt(v6,2 and 31);
    D.ForwardWords(v2,v4,v7);
    v8 := D.Words[D.Check(D.Frame^+9)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := LongInt(Int64(v8) + (4));
    v10 := D.Words[D.Check(D.Frame^+9)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := D.Check(v9);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    D.Bytes[D.ByteIndex(v13,v11)] := Byte(0);
    v14 := D.Words[D.Check(D.Frame^+9)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := D.Words[D.Check(Int64(v14)+3)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    if (v16<v18) or (v16>v18) then D.Trap('range');
    v19 := LongInt(Int64(v16) + (1));
    v20 := LongInt(Int64(v19) + (v19));
    D.ForwardWords(v15,v17,v20);
    v21 := D.Words[D.Global(17)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(Int64(v22)+4)];
    v24 := D.Words[D.Check(Int64(v22)+5)];
    D.ResultWord(v21);
    D.ResultWord(v23);
    D.ResultWord(v24);
    PC := 1893;
    D.Enter(21,D.Frame^);
    Exit;
  B1893:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1902); goto B1902 end else begin D.Step(1897); goto B1897 end;
  B1897:
    PC := 1899;
    D.Enter(25,D.Frame^);
    Exit;
  B1899:
    D.ResultWord(141);
    D.ReturnFrame();
    Exit;
  B1902:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1912;
    D.Enter(21,D.Frame^);
    Exit;
  B1912:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1921); goto B1921 end else begin D.Step(1916); goto B1916 end;
  B1916:
    PC := 1918;
    D.Enter(25,D.Frame^);
    Exit;
  B1918:
    D.ResultWord(141);
    D.ReturnFrame();
    Exit;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+24)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.ExternalWord(D.Target(3),4);
    v9 := v8 and (65535);
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(Int64(v10)+5)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+6)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    v15 := D.Check(Int64(v14)+25);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v15);
    PC := 1961;
    D.Invoke(D.Target(2),3);
    Exit;
  B1961:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(1969); goto B1969 end else begin D.Step(1965); goto B1965 end;
  B1965:
    PC := 1967;
    D.Enter(25,D.Frame^);
    Exit;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 1974;
    D.Enter(24,D.Frame^);
    Exit;
  B1974:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(1982); goto B1982 end else begin D.Step(1978); goto B1978 end;
  B1978:
    PC := 1980;
    D.Enter(25,D.Frame^);
    Exit;
  B1980:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1993); goto B1993 end else begin D.Step(1985); goto B1985 end;
  B1985:
    v1 := D.Global(18);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1991;
    D.Invoke(D.Target(1),18);
    Exit;
  B1991:
    begin D.Step(1999); goto B1999 end;
  B1993:
    v1 := D.Global(17);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1999;
    D.Invoke(D.Target(1),18);
    Exit;
  B1999:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 2003;
    D.Invoke(D.Target(3),12);
    Exit;
  B2003:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2005, B2014, B2017, B2022, B2025, B2031, B2033, B2036, B2042, B2047, B2051, B2054, B2072, B2079, B2083, B2086, B2114;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2005: goto B2005;
      2014: goto B2014;
      2017: goto B2017;
      2022: goto B2022;
      2025: goto B2025;
      2031: goto B2031;
      2033: goto B2033;
      2036: goto B2036;
      2042: goto B2042;
      2047: goto B2047;
      2051: goto B2051;
      2054: goto B2054;
      2072: goto B2072;
      2079: goto B2079;
      2083: goto B2083;
      2086: goto B2086;
      2114: goto B2114;
    else D.Trap('invalid continuation') end;
  B2005:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2017); goto B2017 end else begin D.Step(2014); goto B2014 end;
  B2014:
    D.ResultWord(144);
    D.ReturnFrame();
    Exit;
  B2017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2025); goto B2025 end else begin D.Step(2022); goto B2022 end;
  B2022:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2025:
    v1 := -(1);
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2031;
    D.Invoke(D.Target(3),16);
    Exit;
  B2031:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2033); goto B2033 end;
  B2033:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B2036:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2042;
    D.Invoke(D.Target(1),4);
    Exit;
  B2042:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2054); goto B2054 end else begin D.Step(2047); goto B2047 end;
  B2047:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 2051;
    D.Invoke(D.Target(3),12);
    Exit;
  B2051:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(8);
    PC := 2072;
    D.Invoke(D.Target(1),6);
    Exit;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2086); goto B2086 end else begin D.Step(2079); goto B2079 end;
  B2079:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 2083;
    D.Invoke(D.Target(3),12);
    Exit;
  B2083:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B2086:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(Int64(v5)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v7<v9) or (v7>v9) then D.Trap('range');
    v10 := LongInt(Int64(v7) + (1));
    v11 := LongInt(Int64(v10) + (v10));
    D.ForwardWords(v6,v8,v11);
    v12 := D.Words[D.Global(14)];
    D.ResultWord(v12);
    PC := 2114;
    D.Invoke(D.Target(3),12);
    Exit;
  B2114:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2116, B2125, B2128, B2131, B2137, B2139, B2142, B2148, B2152, B2155, B2167;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2116: goto B2116;
      2125: goto B2125;
      2128: goto B2128;
      2131: goto B2131;
      2137: goto B2137;
      2139: goto B2139;
      2142: goto B2142;
      2148: goto B2148;
      2152: goto B2152;
      2155: goto B2155;
      2167: goto B2167;
    else D.Trap('invalid continuation') end;
  B2116:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2125;
    D.Enter(1,D.Frame^);
    Exit;
  B2125:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2131); goto B2131 end else begin D.Step(2128); goto B2128 end;
  B2128:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B2131:
    v1 := -(1);
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2137;
    D.Invoke(D.Target(3),16);
    Exit;
  B2137:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2142); goto B2142 end else begin D.Step(2139); goto B2139 end;
  B2139:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B2142:
    v1 := D.Words[D.Global(2)];
    v2 := -(1);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2155); goto B2155 end else begin D.Step(2148); goto B2148 end;
  B2148:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 2152;
    D.Invoke(D.Target(3),12);
    Exit;
  B2152:
    D.ResultWord(141);
    D.ReturnFrame();
    Exit;
  B2155:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(21)] := v3;
    v4 := D.Words[D.Global(14)];
    D.ResultWord(v4);
    PC := 2167;
    D.Invoke(D.Target(3),12);
    Exit;
  B2167:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2169, B2184, B2188, B2190, B2196, B2202;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2169: goto B2169;
      2184: goto B2184;
      2188: goto B2188;
      2190: goto B2190;
      2196: goto B2196;
      2202: goto B2202;
    else D.Trap('invalid continuation') end;
  B2169:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2190); goto B2190 end else begin D.Step(2184); goto B2184 end;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2188;
    D.Invoke(D.Target(1),8);
    Exit;
  B2188:
    begin D.Step(2202); goto B2202 end;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2202); goto B2202 end else begin D.Step(2196); goto B2196 end;
  B2196:
    v1 := D.Global(9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2202;
    D.Invoke(D.Target(1),20);
    Exit;
  B2202:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2208, B2215, B2221, B2225;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2208: goto B2208;
      2215: goto B2215;
      2221: goto B2221;
      2225: goto B2225;
    else D.Trap('invalid continuation') end;
  B2208:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(9);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2215;
    D.Invoke(D.Target(1),18);
    Exit;
  B2215:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2225); goto B2225 end else begin D.Step(2221); goto B2221 end;
  B2221:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 2225;
    D.Invoke(D.Target(3),12);
    Exit;
  B2225:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2226, B2242;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2226: goto B2226;
      2242: goto B2242;
    else D.Trap('invalid continuation') end;
  B2226:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2242;
    D.Invoke(D.Target(1),7);
    Exit;
  B2242:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2243, B2247, B2252, B2257, B2264, B2269, B2271;
  var v1, v2: LongInt;
  begin
    case PC of
      2243: goto B2243;
      2247: goto B2247;
      2252: goto B2252;
      2257: goto B2257;
      2264: goto B2264;
      2269: goto B2269;
      2271: goto B2271;
    else D.Trap('invalid continuation') end;
  B2243:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(2247); goto B2247 end;
  B2247:
    v1 := D.Words[D.Global(13)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2271); goto B2271 end else begin D.Step(2252); goto B2252 end;
  B2252:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2271); goto B2271 end else begin D.Step(2257); goto B2257 end;
  B2257:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(13);
    D.ResultWord(v2);
    PC := 2264;
    D.Invoke(D.Target(1),19);
    Exit;
  B2264:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Store(v2);
    PC := 2269;
    D.IndirectCall();
    Exit;
  B2269:
    begin D.Step(2247); goto B2247 end;
  B2271:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2272, B2279, B2284, B2300, B2303, B2305, B2335;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2272: goto B2272;
      2279: goto B2279;
      2284: goto B2284;
      2300: goto B2300;
      2303: goto B2303;
      2305: goto B2305;
      2335: goto B2335;
    else D.Trap('invalid continuation') end;
  B2272:
    D.SaveValues();
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2279); goto B2279 end;
  B2279:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2305); goto B2305 end else begin D.Step(2284); goto B2284 end;
  B2284:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+28)] := v2;
    v3 := D.Global(13);
    v4 := D.Words[D.Check(D.Frame^-1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Check(Int64(v4)+26);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2300;
    D.Invoke(D.Target(1),18);
    Exit;
  B2300:
    PC := 2303;
    D.Invoke(D.Target(1),13);
    Exit;
  B2303:
    begin D.Step(2279); goto B2279 end;
  B2305:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v10)+6)] := 0;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(0);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 2335;
    D.Invoke(D.Target(1),1);
    Exit;
  B2335:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2336, B2355;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2336: goto B2336;
      2355: goto B2355;
    else D.Trap('invalid continuation') end;
  B2336:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Global(11)] := v8;
    PC := 2355;
    D.Enter(29,D.Frame^);
    Exit;
  B2355:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2358, B2373, B2395, B2414, B2437, B2445, B2449, B2467, B2473, B2480, B2486, B2507, B2515, B2519, B2542, B2556, B2569, B2571, B2581, B2593;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2358: goto B2358;
      2373: goto B2373;
      2395: goto B2395;
      2414: goto B2414;
      2437: goto B2437;
      2445: goto B2445;
      2449: goto B2449;
      2467: goto B2467;
      2473: goto B2473;
      2480: goto B2480;
      2486: goto B2486;
      2507: goto B2507;
      2515: goto B2515;
      2519: goto B2519;
      2542: goto B2542;
      2556: goto B2556;
      2569: goto B2569;
      2571: goto B2571;
      2581: goto B2581;
      2593: goto B2593;
    else D.Trap('invalid continuation') end;
  B2358:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2395); goto B2395 end else begin D.Step(2373); goto B2373 end;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+6)] := v10;
    begin D.Step(2593); goto B2593 end;
  B2395:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := Ord(v8 <= v10);
    if v11=0 then begin D.Step(2467); goto B2467 end else begin D.Step(2414); goto B2414 end;
  B2414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+3)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := Ord(v9 = v11);
    if v12=0 then begin D.Step(2445); goto B2445 end else begin D.Step(2437); goto B2437 end;
  B2437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(2449); goto B2449 end;
  B2445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2449); goto B2449 end;
  B2449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    begin D.Step(2581); goto B2581 end;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(2473); goto B2473 end;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2486); goto B2486 end else begin D.Step(2480); goto B2480 end;
  B2480:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2473); goto B2473 end;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := Ord(v8 = v10);
    if v11=0 then begin D.Step(2515); goto B2515 end else begin D.Step(2507); goto B2507 end;
  B2507:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(2519); goto B2519 end;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2519); goto B2519 end;
  B2519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := Ord(v7 = v12);
    if v13=0 then begin D.Step(2556); goto B2556 end else begin D.Step(2542); goto B2542 end;
  B2542:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    begin D.Step(2581); goto B2581 end;
  B2556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 < v7);
    if v8=0 then begin D.Step(2571); goto B2571 end else begin D.Step(2569); goto B2569 end;
  B2569:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2571:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    begin D.Step(2581); goto B2581 end;
  B2581:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    begin D.Step(2593); goto B2593 end;
  B2593:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2595, B2603, B2605, B2612, B2619, B2626, B2633, B2637, B2646;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2595: goto B2595;
      2603: goto B2603;
      2605: goto B2605;
      2612: goto B2612;
      2619: goto B2619;
      2626: goto B2626;
      2633: goto B2633;
      2637: goto B2637;
      2646: goto B2646;
    else D.Trap('invalid continuation') end;
  B2595:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2646); goto B2646 end else begin D.Step(2603); goto B2603 end;
  B2603:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2605); goto B2605 end;
  B2605:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2637); goto B2637 end else begin D.Step(2612); goto B2612 end;
  B2612:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2637); goto B2637 end else begin D.Step(2619); goto B2619 end;
  B2619:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2637); goto B2637 end else begin D.Step(2626); goto B2626 end;
  B2626:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2637); goto B2637 end else begin D.Step(2633); goto B2633 end;
  B2633:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B2637:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2605); goto B2605 end else begin D.Step(2646); goto B2646 end;
  B2646:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2650, B2667, B2688;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2650: goto B2650;
      2667: goto B2667;
      2688: goto B2688;
    else D.Trap('invalid continuation') end;
  B2650:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(2688); goto B2688 end else begin D.Step(2667); goto B2667 end;
  B2667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.Words[D.Global(11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v10)+6)] := 2147483520;
    PC := 2688;
    D.Enter(29,D.Frame^);
    Exit;
  B2688:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2699, B2707, B2708, B2719, B2743, B2745;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2699: goto B2699;
      2707: goto B2707;
      2708: goto B2708;
      2719: goto B2719;
      2743: goto B2743;
      2745: goto B2745;
    else D.Trap('invalid continuation') end;
  B2699:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+9)];
    if v3=0 then begin D.Step(2708); goto B2708 end else begin D.Step(2707); goto B2707 end;
  B2707:
    D.ReturnFrame();
    Exit;
  B2708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+9)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2745); goto B2745 end else begin D.Step(2719); goto B2719 end;
  B2719:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+6)];
    D.Words[D.Global(11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v9)+6)] := 2147483520;
    PC := 2743;
    D.Enter(29,D.Frame^);
    Exit;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    begin D.Step(2745); goto B2745 end;
  B2745:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2746, B2758, B2762;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2746: goto B2746;
      2758: goto B2758;
      2762: goto B2762;
    else D.Trap('invalid continuation') end;
  B2746:
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(16)];
    if v3=0 then begin D.Step(2762); goto B2762 end else begin D.Step(2758); goto B2758 end;
  B2758:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2762;
    D.Invoke(D.Target(3),15);
    Exit;
  B2762:
    D.Words[D.Global(16)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2768, B2782, B2786, B2788, B2791;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2768: goto B2768;
      2782: goto B2782;
      2786: goto B2786;
      2788: goto B2788;
      2791: goto B2791;
    else D.Trap('invalid continuation') end;
  B2768:
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2788); goto B2788 end else begin D.Step(2782); goto B2782 end;
  B2782:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2786;
    D.Invoke(D.Target(3),12);
    Exit;
  B2786:
    begin D.Step(2791); goto B2791 end;
  B2788:
    D.Words[D.Global(16)] := 0;
    begin D.Step(2791); goto B2791 end;
  B2791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2794, B2800, B2806, B2811, B2815, B2817, B2819, B2825, B2827, B2829, B2838, B2859, B2877, B2883, B2893;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2794: goto B2794;
      2800: goto B2800;
      2806: goto B2806;
      2811: goto B2811;
      2815: goto B2815;
      2817: goto B2817;
      2819: goto B2819;
      2825: goto B2825;
      2827: goto B2827;
      2829: goto B2829;
      2838: goto B2838;
      2859: goto B2859;
      2877: goto B2877;
      2883: goto B2883;
      2893: goto B2893;
    else D.Trap('invalid continuation') end;
  B2794:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    begin D.Step(2800); goto B2800 end;
  B2800:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2806); goto B2806 end;
  B2806:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2817); goto B2817 end else begin D.Step(2811); goto B2811 end;
  B2811:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 2815;
    D.Invoke(D.Target(3),15);
    Exit;
  B2815:
    begin D.Step(2806); goto B2806 end;
  B2817:
    PC := 2819;
    D.Enter(35,D.Frame^);
    Exit;
  B2819:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 <> 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2829); goto B2829 end else begin D.Step(2825); goto B2825 end;
  B2825:
    PC := 2827;
    D.Enter(36,D.Frame^);
    Exit;
  B2827:
    begin D.Step(2806); goto B2806 end;
  B2829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Global(9);
    D.ResultWord(v3);
    PC := 2838;
    D.Invoke(D.Target(1),19);
    Exit;
  B2838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Mask^;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    D.Words[D.Check(D.Frame^+4)] := v4;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(2877); goto B2877 end else begin D.Step(2859); goto B2859 end;
  B2859:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Global(11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+6)] := 2147483520;
    PC := 2877;
    D.Enter(29,D.Frame^);
    Exit;
  B2877:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2883;
    D.Invoke(D.Target(1),20);
    Exit;
  B2883:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v4;
    PC := 2893;
    D.Enter(36,D.Frame^);
    Exit;
  B2893:
    begin D.Step(2800); goto B2800 end;
  end;
  procedure Routine38;
  label B2895, B2899, B2901;
  var v1, v2: LongInt;
  begin
    case PC of
      2895: goto B2895;
      2899: goto B2899;
      2901: goto B2901;
    else D.Trap('invalid continuation') end;
  B2895:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2899;
    D.Enter(30,D.Frame^);
    Exit;
  B2899:
    PC := 2901;
    D.Enter(36,D.Frame^);
    Exit;
  B2901:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2902, B2920, B2921, B2958, B2964, B2967, B2968, B2970, B2997, B3002, B3012, B3015, B3016, B3029, B3034, B3035, B3075, B3078, B3089, B3095, B3097, B3102, B3105, B3106, B3140, B3143, B3145, B3148, B3151, B3152, B3184, B3189, B3192, B3195, B3196, B3214, B3222, B3225, B3228, B3229, B3234, B3249, B3252, B3255, B3256, B3261, B3264, B3267, B3270, B3271, B3283, B3291, B3310, B3316, B3322, B3329, B3332, B3334, B3346, B3350, B3352;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      2902: goto B2902;
      2920: goto B2920;
      2921: goto B2921;
      2958: goto B2958;
      2964: goto B2964;
      2967: goto B2967;
      2968: goto B2968;
      2970: goto B2970;
      2997: goto B2997;
      3002: goto B3002;
      3012: goto B3012;
      3015: goto B3015;
      3016: goto B3016;
      3029: goto B3029;
      3034: goto B3034;
      3035: goto B3035;
      3075: goto B3075;
      3078: goto B3078;
      3089: goto B3089;
      3095: goto B3095;
      3097: goto B3097;
      3102: goto B3102;
      3105: goto B3105;
      3106: goto B3106;
      3140: goto B3140;
      3143: goto B3143;
      3145: goto B3145;
      3148: goto B3148;
      3151: goto B3151;
      3152: goto B3152;
      3184: goto B3184;
      3189: goto B3189;
      3192: goto B3192;
      3195: goto B3195;
      3196: goto B3196;
      3214: goto B3214;
      3222: goto B3222;
      3225: goto B3225;
      3228: goto B3228;
      3229: goto B3229;
      3234: goto B3234;
      3249: goto B3249;
      3252: goto B3252;
      3255: goto B3255;
      3256: goto B3256;
      3261: goto B3261;
      3264: goto B3264;
      3267: goto B3267;
      3270: goto B3270;
      3271: goto B3271;
      3283: goto B3283;
      3291: goto B3291;
      3310: goto B3310;
      3316: goto B3316;
      3322: goto B3322;
      3329: goto B3329;
      3332: goto B3332;
      3334: goto B3334;
      3346: goto B3346;
      3350: goto B3350;
      3352: goto B3352;
    else D.Trap('invalid continuation') end;
  B2902:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2921); goto B2921 end else begin D.Step(2920); goto B2920 end;
  B2920:
    D.ReturnFrame();
    Exit;
  B2921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := v8 and (240);
    v10 := LongInt(RorDWord(Cardinal(v9),2 and 31));
    D.Words[D.Check(D.Frame^+17)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(RorDWord(Cardinal(v12),16 and 31));
    v14 := D.Words[D.Global(3)];
    v15 := v13 and (v14);
    D.Words[D.Check(D.Frame^+13)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    if v16=$7FFFFF80 then D.Trap('NIL');
    v17 := D.Words[D.Check(D.Frame^+17)];
    v18 := SarLongInt(v17,2 and 31);
    D.ResultWord(v16);
    D.ResultWord(14);
    D.ResultWord(v18);
    PC := 2958;
    D.Enter(8,D.Frame^);
    Exit;
  B2958:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2968); goto B2968 end else begin D.Step(2964); goto B2964 end;
  B2964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2967;
    D.Enter(30,D.Frame^);
    Exit;
  B2967:
    D.ReturnFrame();
    Exit;
  B2968:
    PC := 2970;
    D.Enter(35,D.Frame^);
    Exit;
  B2970:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Global(3)];
    v4 := v2 and (v3);
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Bytes[D.ByteIndex(v9,9)];
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := D.Check(D.Frame^+8);
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(D.Frame^+14)];
    v15 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 2997;
    D.Enter(32,D.Frame^);
    Exit;
  B2997:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3097); goto B3097 end else begin D.Step(3002); goto B3002 end;
  B3002:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Bytes[D.ByteIndex(v1,8)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3016); goto B3016 end else begin D.Step(3012); goto B3012 end;
  B3012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3015;
    D.Enter(38,D.Frame^);
    Exit;
  B3015:
    D.ReturnFrame();
    Exit;
  B3016:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3035); goto B3035 end else begin D.Step(3029); goto B3029 end;
  B3029:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 3034;
    D.Enter(38,D.Frame^);
    Exit;
  B3034:
    D.ReturnFrame();
    Exit;
  B3035:
    v1 := D.Words[D.Global(12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v4)+7)] := 0;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v13)+6)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+8)];
    if v14=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v14)+9)] := 0;
    v15 := D.Words[D.Check(D.Frame^+16)];
    v16 := Ord(v15 > 5);
    if v16=0 then begin D.Step(3078); goto B3078 end else begin D.Step(3075); goto B3075 end;
  B3075:
    D.Words[D.Check(D.Frame^+16)] := 5;
    begin D.Step(3078); goto B3078 end;
  B3078:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) * (50));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 3089;
    D.Enter(28,D.Frame^);
    Exit;
  B3089:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3095;
    D.Invoke(D.Target(1),18);
    Exit;
  B3095:
    begin D.Step(3106); goto B3106 end;
  B3097:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+9)];
    if v2=0 then begin D.Step(3106); goto B3106 end else begin D.Step(3102); goto B3102 end;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3105;
    D.Enter(38,D.Frame^);
    Exit;
  B3105:
    D.ReturnFrame();
    Exit;
  B3106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := v4 and (-524288);
    v6 := LongInt(RorDWord(Cardinal(v5),16 and 31));
    D.Words[D.Check(Int64(v2)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(3)];
    v11 := v9 and (v10);
    D.Words[D.Check(D.Frame^+16)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := Ord(v11 > v14);
    if v15<>0 then begin D.ResultWord(1); begin D.Step(3143); goto B3143 end end else begin D.Step(3140); goto B3140 end;
  B3140:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(3143); goto B3143 end;
  B3143:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3152); goto B3152 end else begin D.Step(3145); goto B3145 end;
  B3145:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3148;
    D.Enter(34,D.Frame^);
    Exit;
  B3148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3151;
    D.Enter(38,D.Frame^);
    Exit;
  B3151:
    D.ReturnFrame();
    Exit;
  B3152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(Int64(v2)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(Int64(v9)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := v14 and (262144);
    v16 := Ord(v15=0);
    if v16=0 then begin D.Step(3214); goto B3214 end else begin D.Step(3184); goto B3184 end;
  B3184:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(3196); goto B3196 end else begin D.Step(3189); goto B3189 end;
  B3189:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3192;
    D.Enter(34,D.Frame^);
    Exit;
  B3192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3195;
    D.Enter(38,D.Frame^);
    Exit;
  B3195:
    D.ReturnFrame();
    Exit;
  B3196:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v5) + (v8));
    D.Words[D.Check(Int64(v2)+8)] := v9;
    begin D.Step(3229); goto B3229 end;
  B3214:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := v3 and (7);
    if v4=0 then begin D.Step(3229); goto B3229 end else begin D.Step(3222); goto B3222 end;
  B3222:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3225;
    D.Enter(34,D.Frame^);
    Exit;
  B3225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3228;
    D.Enter(38,D.Frame^);
    Exit;
  B3228:
    D.ReturnFrame();
    Exit;
  B3229:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(3256); goto B3256 end else begin D.Step(3234); goto B3234 end;
  B3234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := Ord(v7 > v9);
    if v10=0 then begin D.Step(3256); goto B3256 end else begin D.Step(3249); goto B3249 end;
  B3249:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3252;
    D.Enter(34,D.Frame^);
    Exit;
  B3252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3255;
    D.Enter(38,D.Frame^);
    Exit;
  B3255:
    D.ReturnFrame();
    Exit;
  B3256:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3261;
    D.Enter(31,D.Frame^);
    Exit;
  B3261:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3271); goto B3271 end else begin D.Step(3264); goto B3264 end;
  B3264:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3267;
    D.Enter(34,D.Frame^);
    Exit;
  B3267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3270;
    D.Enter(38,D.Frame^);
    Exit;
  B3270:
    D.ReturnFrame();
    Exit;
  B3271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+7)];
    if v6=0 then begin D.Step(3350); goto B3350 end else begin D.Step(3283); goto B3283 end;
  B3283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(3350); goto B3350 end else begin D.Step(3291); goto B3291 end;
  B3291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := Ord(v9 = v11);
    if v12=0 then begin D.Step(3350); goto B3350 end else begin D.Step(3310); goto B3310 end;
  B3310:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (10));
    D.ResultWord(v2);
    PC := 3316;
    D.Enter(26,D.Frame^);
    Exit;
  B3316:
    v1 := D.Global(10);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3322;
    D.Invoke(D.Target(1),20);
    Exit;
  B3322:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3334); goto B3334 end else begin D.Step(3329); goto B3329 end;
  B3329:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3332;
    D.Enter(19,D.Frame^);
    Exit;
  B3332:
    begin D.Step(3346); goto B3346 end;
  B3334:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    PC := 3346;
    D.IndirectCall();
    Exit;
  B3346:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3350;
    D.Enter(33,D.Frame^);
    Exit;
  B3350:
    PC := 3352;
    D.Enter(36,D.Frame^);
    Exit;
  B3352:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3353, B3358, B3363;
  var v1: LongInt;
  begin
    case PC of
      3353: goto B3353;
      3358: goto B3358;
      3363: goto B3363;
    else D.Trap('invalid continuation') end;
  B3353:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3358;
    D.Invoke(D.Target(3),3);
    Exit;
  B3358:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3363;
    D.Invoke(D.Target(3),3);
    Exit;
  B3363:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3364, B3411, B3417, B3423, B3429, B3440, B3442, B3446, B3457, B3459, B3463, B3468, B3474, B3479, B3484, B3499, B3506, B3511, B3523, B3528, B3533, B3558, B3563, B3582, B3585, B3591, B3596, B3600;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3364: goto B3364;
      3411: goto B3411;
      3417: goto B3417;
      3423: goto B3423;
      3429: goto B3429;
      3440: goto B3440;
      3442: goto B3442;
      3446: goto B3446;
      3457: goto B3457;
      3459: goto B3459;
      3463: goto B3463;
      3468: goto B3468;
      3474: goto B3474;
      3479: goto B3479;
      3484: goto B3484;
      3499: goto B3499;
      3506: goto B3506;
      3511: goto B3511;
      3523: goto B3523;
      3528: goto B3528;
      3533: goto B3533;
      3558: goto B3558;
      3563: goto B3563;
      3582: goto B3582;
      3585: goto B3585;
      3591: goto B3591;
      3596: goto B3596;
      3600: goto B3600;
    else D.Trap('invalid continuation') end;
  B3364:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(2)] := v1;
    v2 := -(1);
    D.Words[D.Global(20)] := v2;
    v3 := -(1);
    D.Words[D.Global(21)] := v3;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(16)] := 0;
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3411;
    D.Invoke(D.Target(3),11);
    Exit;
  B3411:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3417;
    D.Invoke(D.Target(3),11);
    Exit;
  B3417:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(1);
    PC := 3423;
    D.Invoke(D.Target(3),11);
    Exit;
  B3423:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3429;
    D.Invoke(D.Target(3),11);
    Exit;
  B3429:
    v1 := D.Global(5);
    v2 := D.Token(0,15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(512);
    PC := 3440;
    D.Invoke(D.Target(3),41);
    Exit;
  B3440:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3446); goto B3446 end else begin D.Step(3442); goto B3442 end;
  B3442:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3446:
    v1 := D.Global(8);
    v2 := D.Token(0,37);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(512);
    PC := 3457;
    D.Invoke(D.Target(3),41);
    Exit;
  B3457:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3463); goto B3463 end else begin D.Step(3459); goto B3459 end;
  B3459:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3463:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 63;
    begin D.Step(3468); goto B3468 end;
  B3468:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3474;
    D.Invoke(D.Target(1),4);
    Exit;
  B3474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3484); goto B3484 end else begin D.Step(3479); goto B3479 end;
  B3479:
    D.ResultWord(128);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v1)+9)] := 144;
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 3499;
    D.Invoke(D.Target(1),4);
    Exit;
  B3499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3511); goto B3511 end else begin D.Step(3506); goto B3506 end;
  B3506:
    D.ResultWord(128);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(11)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 3523;
    D.Invoke(D.Target(1),4);
    Exit;
  B3523:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3533); goto B3533 end else begin D.Step(3528); goto B3528 end;
  B3528:
    D.ResultWord(128);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Token(0,27);
    D.Words[D.Check(Int64(v6)+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(3468); goto B3468 end else begin D.Step(3558); goto B3558 end;
  B3558:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 255;
    begin D.Step(3563); goto B3563 end;
  B3563:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Token(0,20);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(3563); goto B3563 end else begin D.Step(3582); goto B3582 end;
  B3582:
    PC := 3585;
    D.Invoke(D.Target(3),33);
    Exit;
  B3585:
    v1 := D.Token(0,39);
    D.ResultWord(v1);
    PC := 3591;
    D.Invoke(D.Target(3),40);
    Exit;
  B3591:
    v1 := D.Argument();
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    PC := 3596;
    D.Invoke(D.Target(3),2);
    Exit;
  B3596:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 3600;
    D.Invoke(D.Target(3),2);
    Exit;
  B3600:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3601, B3608, B3610, B3614, B3634, B3638, B3642;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3601: goto B3601;
      3608: goto B3608;
      3610: goto B3610;
      3614: goto B3614;
      3634: goto B3634;
      3638: goto B3638;
      3642: goto B3642;
    else D.Trap('invalid continuation') end;
  B3601:
    D.Reserve(2);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(2);
    PC := 3608;
    D.Enter(5,D.Frame^);
    Exit;
  B3608:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3614); goto B3614 end else begin D.Step(3610); goto B3610 end;
  B3610:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3614:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := 3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+3)] := 3;
    v5 := D.Pool()+1;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3634;
    D.Enter(6,D.Frame^);
    Exit;
  B3634:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(3642); goto B3642 end else begin D.Step(3638); goto B3638 end;
  B3638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3642:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3643, B3674;
  begin
    case PC of
      3643: goto B3643;
      3674: goto B3674;
    else D.Trap('invalid continuation') end;
  B3643:
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(3)] := 65535;
    PC := 3674;
    D.Enter(40,D.Frame^);
    Exit;
  B3674:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    168..260: Routine8;
    284..325: Routine10;
    327..373: Routine11;
    376..403: Routine9;
    404..468: Routine12;
    471..740: Routine13;
    765..817: Routine14;
    823..862: Routine15;
    864..959: Routine1;
    961..1128: Routine17;
    1129..1219: Routine18;
    1220..1258: Routine16;
    1259..1411: Routine2;
    1413..1413: Routine19;
    1415..1415: Routine20;
    1417..1478: Routine3;
    1480..1529: Routine4;
    1531..1567: Routine21;
    1569..1620: Routine24;
    1625..1672: Routine25;
    1673..2003: Routine6;
    2005..2114: Routine7;
    2116..2167: Routine5;
    2169..2202: Routine26;
    2208..2225: Routine27;
    2226..2242: Routine28;
    2243..2271: Routine29;
    2272..2335: Routine22;
    2336..2355: Routine30;
    2358..2593: Routine31;
    2595..2646: Routine32;
    2650..2688: Routine33;
    2699..2745: Routine34;
    2746..2762: Routine35;
    2768..2791: Routine36;
    2794..2893: Routine37;
    2895..2901: Routine38;
    2902..3352: Routine23;
    3353..3363: Routine39;
    3364..3600: Routine40;
    3601..3642: Routine41;
    3643..3674: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
