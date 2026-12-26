unit ExAot122_SIOws;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/SIOws.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init122(var Image: TCodeModule);
procedure Run122(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init122(var Image: TCodeModule);
  const DataBytes: array[0..167] of Byte = (
    83,73,79,119,115,0,0,0,94,3,0,0,97,3,0,0,100,3,0,0,58,3,0,0,124,3,0,0,107,3,0,0,
    124,3,0,0,104,3,0,0,85,4,0,0,34,3,0,0,246,3,0,0,191,3,0,0,129,3,0,0,143,3,0,0,
    161,3,0,0,140,3,0,0,89,1,0,0,42,1,0,0,89,0,0,0,72,0,0,0,127,0,0,0,129,1,0,0,
    182,1,0,0,26,2,0,0,188,2,0,0,248,2,0,0,30,0,0,0,0,1,0,0,28,0,0,0,2,0,0,0,
    26,0,0,0,4,0,0,0,23,0,0,0,0,1,0,0,21,0,0,0,4,0,0,0,18,0,0,0,0,1,0,0,
    15,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'SIOws'; Path := Name+'.pas';
    Pool := 10; Procs := 18; Code := Procs;
    Multi := 7; Extra := 810;
    Globals := 37; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 56;
    Imports[1].Target := 55;
    Imports[2].Target := 0;
    Imports[3].Target := 58;
  end end;

procedure Run122(var PC: Integer; const D: TDirectContext);
  procedure Routine11;
  label B72, B79, B88;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      72: goto B72;
      79: goto B79;
      88: goto B88;
    else D.Trap('invalid continuation') end;
  B72:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 99;
    begin D.Step(79); goto B79 end;
  B79:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(79); goto B79 end else begin D.Step(88); goto B88 end;
  B88:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B89, B94, B98, B102, B106, B111, B112, B115, B116, B121, B126;
  var v1, v2: LongInt;
  begin
    case PC of
      89: goto B89;
      94: goto B94;
      98: goto B98;
      102: goto B102;
      106: goto B106;
      111: goto B111;
      112: goto B112;
      115: goto B115;
      116: goto B116;
      121: goto B121;
      126: goto B126;
    else D.Trap('invalid continuation') end;
  B89:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    PC := 94;
    D.Enter(11,D.Frame^);
    Exit;
  B94:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    PC := 98;
    D.Enter(11,D.Frame^);
    Exit;
  B98:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    PC := 102;
    D.Enter(11,D.Frame^);
    Exit;
  B102:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    PC := 106;
    D.Enter(11,D.Frame^);
    Exit;
  B106:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := 64;
    PC := 111;
    D.Enter(11,D.Frame^);
    Exit;
  B111:
    PC := 112;
    D.Enter(11,D.Frame^);
    Exit;
  B112:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(115); goto B115 end;
  B115:
    PC := 116;
    D.Enter(11,D.Frame^);
    Exit;
  B116:
    D.Words[D.Global(22)] := 39;
    PC := 121;
    D.Enter(11,D.Frame^);
    Exit;
  B121:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    PC := 126;
    D.Enter(11,D.Frame^);
    Exit;
  B126:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B127, B129, B135, B146, B151, B158, B169, B173, B188, B202, B213, B221, B228, B241, B252, B263, B286, B291, B296;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      127: goto B127;
      129: goto B129;
      135: goto B135;
      146: goto B146;
      151: goto B151;
      158: goto B158;
      169: goto B169;
      173: goto B173;
      188: goto B188;
      202: goto B202;
      213: goto B213;
      221: goto B221;
      228: goto B228;
      241: goto B241;
      252: goto B252;
      263: goto B263;
      286: goto B286;
      291: goto B291;
      296: goto B296;
    else D.Trap('invalid continuation') end;
  B127:
    D.Reserve(3);
    begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := 2 and (v2);
    if v3=0 then begin D.Step(221); goto B221 end else begin D.Step(135); goto B135 end;
  B135:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (255);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(188); goto B188 end else begin D.Step(146); goto B146 end;
  B146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(173); goto B173 end else begin D.Step(151); goto B151 end;
  B151:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(25)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(169); goto B169 end else begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Words[D.Global(22)];
    v2 := v1 or (32);
    D.Words[D.Global(22)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(291); goto B291 end;
  B173:
    v1 := D.Words[D.Global(22)];
    v2 := v1 and not (32);
    D.Words[D.Global(22)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v5;
    begin D.Step(291); goto B291 end;
  B188:
    v1 := D.Words[D.Global(17)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (31);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(291); goto B291 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(17)] := v4;
    v5 := D.Words[D.Global(12)];
    if v5=0 then begin D.Step(291); goto B291 end else begin D.Step(213); goto B213 end;
  B213:
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Global(11)];
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Global(13)];
    D.Words[D.Global(11)] := v2;
    begin D.Step(291); goto B291 end;
  B221:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(25)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(241); goto B241 end else begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Words[D.Global(22)];
    v2 := v1 and not (32);
    D.Words[D.Global(22)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(291); goto B291 end;
  B241:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(24)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(263); goto B263 end else begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(10);
    begin D.Step(291); goto B291 end;
  B263:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(24)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := v4 and (1023);
    D.Words[D.Global(24)] := v5;
    v6 := D.Words[D.Global(27)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Global(27)] := v7;
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(291); goto B291 end else begin D.Step(286); goto B286 end;
  B286:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 291;
    D.Invoke(D.Target(2),12);
    Exit;
  B291:
    v1 := D.Global(10);
    v2 := D.Global(11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 296;
    D.TransferProcess();
    Exit;
  B296:
    begin D.Step(129); goto B129 end;
  end;
  procedure Routine9;
  label B298, B321, B330, B337, B342;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      298: goto B298;
      321: goto B321;
      330: goto B330;
      337: goto B337;
      342: goto B342;
    else D.Trap('invalid continuation') end;
  B298:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v4 := D.Words[D.Global(20)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := v5 and (255);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Global(19)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(330); goto B330 end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(20)] := v4;
    begin D.Step(330); goto B330 end;
  B330:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(342); goto B342 end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    PC := 342;
    D.Invoke(D.Target(2),12);
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B345, B360, B367;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      345: goto B345;
      360: goto B360;
      367: goto B367;
    else D.Trap('invalid continuation') end;
  B345:
    D.Reserve(2);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(17)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(367); goto B367 end else begin D.Step(360); goto B360 end;
  B360:
    D.Words[D.Global(12)] := 1;
    v1 := D.Global(13);
    v2 := D.Global(14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 367;
    D.TransferProcess();
    Exit;
  B367:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := v5 and (31);
    D.Words[D.Global(16)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B385, B395, B403, B408, B416, B422, B430;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      385: goto B385;
      395: goto B395;
      403: goto B403;
      408: goto B408;
      416: goto B416;
      422: goto B422;
      430: goto B430;
    else D.Trap('invalid continuation') end;
  B385:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (16);
    if v4=0 then begin D.Step(403); goto B403 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := -2013265919;
    D.ReturnFrame();
    Exit;
  B403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (8);
    if v2=0 then begin D.Step(416); goto B416 end else begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := -2113929215;
    D.ReturnFrame();
    Exit;
  B416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(430); goto B430 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := -2080374783;
    D.ReturnFrame();
    Exit;
  B430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := -2147483647;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B438, B463, B468, B481, B488, B492, B499, B537;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      438: goto B438;
      463: goto B463;
      468: goto B468;
      481: goto B481;
      488: goto B488;
      492: goto B492;
      499: goto B499;
      537: goto B537;
    else D.Trap('invalid continuation') end;
  B438:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    D.Words[D.Check(D.Frame^+10)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+6)] := 0;
    begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(537); goto B537 end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Global(19)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(499); goto B499 end else begin D.Step(481); goto B481 end;
  B481:
    v1 := -(1);
    v2 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 488;
    D.Invoke(D.Target(2),16);
    Exit;
  B488:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(499); goto B499 end else begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  B499:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Global(19)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := v5 and (255);
    D.Words[D.Global(19)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := v11 and (255);
    D.Bytes[D.ByteIndex(v8,v10)] := Byte(v12);
    v13 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (5));
    Inc(D.Words[D.Check(v15)],1);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v16) + (6));
    Inc(D.Words[D.Check(v17)],1);
    begin D.Step(463); goto B463 end;
  B537:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B538, B557, B562, B593, B600, B602, B615, B642, B653, B664, B668, B678, B682, B692, B696;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      538: goto B538;
      557: goto B557;
      562: goto B562;
      593: goto B593;
      600: goto B600;
      602: goto B602;
      615: goto B615;
      642: goto B642;
      653: goto B653;
      664: goto B664;
      668: goto B668;
      678: goto B678;
      682: goto B682;
      692: goto B692;
      696: goto B696;
    else D.Trap('invalid continuation') end;
  B538:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(696); goto B696 end else begin D.Step(562); goto B562 end;
  B562:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v3 := D.Words[D.Global(25)];
    v4 := LongInt(Int64(1024) + (v3));
    v5 := D.Words[D.Global(24)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := v6 and (1023);
    v8 := LongInt(Int64(1024) - (v7));
    v9 := LongInt(Int64(v8) - (2));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 > 0);
    if v10=0 then begin D.Step(668); goto B668 end else begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(602); goto B602 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(602); goto B602 end;
  B602:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Global(25)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := v7 and (1023);
    D.Words[D.Global(25)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := Ord(v10 = v11);
    if v12=0 then begin D.Step(615); goto B615 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(664); goto B664 end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Global(22)];
    v2 := v1 or (32);
    D.Words[D.Global(22)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(664); goto B664 end;
  B664:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v1;
    begin D.Step(557); goto B557 end;
  B668:
    D.Words[D.Global(27)] := 153;
    v1 := D.Words[D.Global(26)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 678;
    D.Invoke(D.Target(2),16);
    Exit;
  B678:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(692); goto B692 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v4;
    D.ReturnFrame();
    Exit;
  B692:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Mask^ := v1;
    begin D.Step(557); goto B557 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B700, B716, B719, B733, B741, B746, B751, B759;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      700: goto B700;
      716: goto B716;
      719: goto B719;
      733: goto B733;
      741: goto B741;
      746: goto B746;
      751: goto B751;
      759: goto B759;
    else D.Trap('invalid continuation') end;
  B700:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Global(20)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(719); goto B719 end else begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B719:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Check(Int64(v2)+19);
    v4 := KronosDivide(v3,20,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(21)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 733;
    D.Invoke(D.Target(2),16);
    Exit;
  B733:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(746); goto B746 end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 134;
    D.ReturnFrame();
    Exit;
  B746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(759); goto B759 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := -2147483135;
    D.ReturnFrame();
    Exit;
  B759:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B760, B766, B801;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      760: goto B760;
      766: goto B766;
      801: goto B801;
    else D.Trap('invalid continuation') end;
  B760:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(766); goto B766 end;
  B766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(8519921) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := 64;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(766); goto B766 end else begin D.Step(801); goto B801 end;
  B801:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B802, B823, B826, B839, B848, B859, B862, B864, B865, B867, B868, B871, B872, B874, B875, B891, B892;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      802: goto B802;
      823: goto B823;
      826: goto B826;
      839: goto B839;
      848: goto B848;
      859: goto B859;
      862: goto B862;
      864: goto B864;
      865: goto B865;
      867: goto B867;
      868: goto B868;
      871: goto B871;
      872: goto B872;
      874: goto B874;
      875: goto B875;
      891: goto B891;
      892: goto B892;
    else D.Trap('invalid continuation') end;
  B802:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := Ord((v6>=0) and (v6<=7));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(891); goto B891 end else begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B826:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Global(20)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(848); goto B848 end else begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(19)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+6)] := v4;
    begin D.Step(859); goto B859 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Global(20)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(256) - (v4));
    D.Words[D.Check(Int64(v1)+6)] := v5;
    begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 864;
    D.Enter(14,D.Frame^);
    Exit;
  B864:
    D.ReturnFrame();
    Exit;
  B865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 867;
    D.Enter(15,D.Frame^);
    Exit;
  B867:
    D.ReturnFrame();
    Exit;
  B868:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 871;
    D.Enter(16,D.Frame^);
    Exit;
  B871:
    D.ReturnFrame();
    Exit;
  B872:
    PC := 874;
    D.Enter(17,D.Frame^);
    Exit;
  B874:
    D.ReturnFrame();
    Exit;
  B875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := 34;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := 19200;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+6)] := v6;
    D.ReturnFrame();
    Exit;
  B891:
    v1 := D.Argument();
    begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B897, B901, B904;
  var v1, v2: LongInt;
  begin
    case PC of
      897: goto B897;
      901: goto B901;
      904: goto B904;
    else D.Trap('invalid continuation') end;
  B897:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(904); goto B904 end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B904:
    D.Words[D.Global(3)] := 30;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B908, B909, B910;
  begin
    case PC of
      908: goto B908;
      909: goto B909;
      910: goto B910;
    else D.Trap('invalid continuation') end;
  B908:
    PC := 909;
    D.Enter(8,D.Frame^);
    Exit;
  B909:
    PC := 910;
    D.Enter(9,D.Frame^);
    Exit;
  B910:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B911, B919, B920, B923, B926;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      911: goto B911;
      919: goto B919;
      920: goto B920;
      923: goto B923;
      926: goto B926;
    else D.Trap('invalid continuation') end;
  B911:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 <> v4);
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(920); goto B920 end else begin D.Step(919); goto B919 end;
  B919:
    D.ReturnFrame();
    Exit;
  B920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(926); goto B926 end else begin D.Step(923); goto B923 end;
  B923:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  B926:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B929, B945, B950, B954, B957;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      929: goto B929;
      945: goto B945;
      950: goto B950;
      954: goto B954;
      957: goto B957;
    else D.Trap('invalid continuation') end;
  B929:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v4 := D.ProcessBase^;
    D.Words[D.Global(13)] := v4;
    D.Words[D.Global(12)] := 1;
    PC := 945;
    D.Invoke(D.Target(2),1);
    Exit;
  B945:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 950;
    D.Invoke(D.Target(2),9);
    Exit;
  B950:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and not (2);
    D.Mask^ := v2;
    begin D.Step(954); goto B954 end;
  B954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    PC := 957;
    D.IndirectCall();
    Exit;
  B957:
    begin D.Step(954); goto B954 end;
  end;
  procedure Routine3;
  label B959, B967, B968;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      959: goto B959;
      967: goto B967;
      968: goto B968;
    else D.Trap('invalid continuation') end;
  B959:
    D.Reserve(1);
    v1 := D.Words[D.Global(29)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(967); goto B967 end;
  B967:
    D.ReturnFrame();
    Exit;
  B968:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(29)];
    v5 := D.Words[D.Global(28)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v7)+0)] := 0;
    v8 := D.Words[D.Global(29)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Global(29)] := v9;
    v10 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v10)+0)] := 0;
    v11 := D.Words[D.Global(29)];
    v12 := D.Words[D.Global(28)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v14)+0)] := 0;
    D.Words[D.Global(29)] := 2147483520;
    v15 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v15)+0)] := 64;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v16;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1014, B1023, B1026, B1028, B1031, B1075, B1107;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1014: goto B1014;
      1023: goto B1023;
      1026: goto B1026;
      1028: goto B1028;
      1031: goto B1031;
      1075: goto B1075;
      1107: goto B1107;
    else D.Trap('invalid continuation') end;
  B1014:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1026); goto B1026 end end else begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 3);
    D.ResultWord(v2);
    begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1028); goto B1028 end;
  B1028:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(8519920) + (v2));
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(8519921) + (v5));
    D.Words[D.Global(8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(20) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Mask^;
    v10 := v9 and not (3);
    D.Mask^ := v10;
    D.Words[D.Check(D.Frame^+6)] := v9;
    v11 := D.Token(0,12);
    v12 := D.Words[D.Global(30)];
    v13 := D.Global(10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(256);
    D.ResultWord(v13);
    PC := 1075;
    D.Invoke(D.Target(2),24);
    Exit;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(28)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(29)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Global(28)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Global(11);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    D.Mask^ := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    PC := 1107;
    D.Enter(10,D.Frame^);
    Exit;
  B1107:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1109, B1127, B1133, B1138, B1143, B1187, B1194;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1109: goto B1109;
      1127: goto B1127;
      1133: goto B1133;
      1138: goto B1138;
      1143: goto B1143;
      1187: goto B1187;
      1194: goto B1194;
    else D.Trap('invalid continuation') end;
  B1109:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(29)] := 2147483520;
    PC := 1127;
    D.Invoke(D.Target(2),33);
    Exit;
  B1127:
    v1 := D.Token(0,3);
    D.ResultWord(v1);
    PC := 1133;
    D.Invoke(D.Target(2),40);
    Exit;
  B1133:
    v1 := D.Argument();
    D.Words[D.Global(31)] := v1;
    if v1=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Global(31)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1143:
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(6)] := 19;
    D.Words[D.Global(12)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Global(3)] := v2;
    D.Words[D.Global(5)] := 17;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Global(7)] := v3;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(19)] := 0;
    D.Words[D.Global(24)] := 0;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(25)] := 0;
    v4 := -(1);
    D.Words[D.Global(27)] := v4;
    v5 := D.Words[D.Global(21)];
    D.ResultWord(v5);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 1187;
    D.Invoke(D.Target(2),11);
    Exit;
  B1187:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 1194;
    D.Invoke(D.Target(2),11);
    Exit;
  B1194:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    72..88: Routine11;
    89..126: Routine10;
    127..296: Routine12;
    298..342: Routine9;
    345..367: Routine8;
    385..430: Routine13;
    438..537: Routine14;
    538..696: Routine15;
    700..759: Routine16;
    760..801: Routine17;
    802..892: Routine1;
    897..904: Routine4;
    908..910: Routine7;
    911..926: Routine5;
    929..957: Routine6;
    959..968: Routine3;
    1014..1107: Routine2;
    1109..1194: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
