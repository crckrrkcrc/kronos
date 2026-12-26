unit ExAot660_chain;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.6/chain.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init660(var Image: TCodeModule);
procedure Run660(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init660(var Image: TCodeModule);
  const DataBytes: array[0..259] of Byte = (
    99,104,97,105,110,0,0,0,37,51,100,45,37,45,49,53,115,0,0,0,37,49,53,115,0,0,0,0,32,45,32,37,
    45,49,53,115,0,0,0,0,32,58,32,37,100,32,37,100,32,37,100,32,61,32,37,100,92,110,0,0,92,110,0,0,
    59,92,110,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,0,0,0,37,51,100,32,37,45,56,115,
    0,0,0,0,37,45,49,54,115,32,0,0,92,110,0,0,99,104,97,105,110,32,60,102,105,108,101,32,110,97,109,101,
    62,32,91,45,99,118,105,116,93,0,0,0,46,99,111,110,0,0,0,0,67,114,101,97,116,101,32,110,101,119,32,109,
    111,100,101,108,32,63,0,0,87,114,105,116,101,32,109,111,100,105,102,105,101,100,32,109,111,100,101,108,32,63,0,0,
    58,32,37,100,32,37,100,92,110,0,0,0,36,0,0,0,75,1,0,0,28,0,0,0,39,0,0,0,86,0,0,0,
    205,0,0,0,11,1,0,0,60,1,0,0,7,0,0,0,11,0,0,0,3,0,0,0,4,0,0,0,2,0,0,0,
    4,0,0,0);

  begin with Image do begin
    Name := 'chain'; Path := Name+'.pas';
    Pool := 52; Procs := 7; Code := Procs;
    Multi := 3; Extra := 19;
    Globals := 22; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 0;
    Imports[2].Target := 427;
    Imports[3].Target := 852;
    Imports[4].Target := 845;
    Imports[5].Target := 605;
    Imports[6].Target := 425;
    Imports[7].Target := 423;
    Imports[8].Target := 849;
  end end;

procedure Run660(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      28: goto B28;
    else D.Trap('invalid continuation') end;
  B28:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B39, B49, B50, B55, B60, B80;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      39: goto B39;
      49: goto B49;
      50: goto B50;
      55: goto B55;
      60: goto B60;
      80: goto B80;
    else D.Trap('invalid continuation') end;
  B39:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(50); goto B50 end else begin D.Step(49); goto B49 end;
  B49:
    D.ReturnFrame();
    Exit;
  B50:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(60); goto B60 end else begin D.Step(55); goto B55 end;
  B55:
    D.Words[D.Global(5)] := 0;
    PC := 60;
    D.Invoke(D.Target(1),14);
    Exit;
  B60:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (1));
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) + (11));
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 80;
    D.Invoke(D.Target(1),12);
    Exit;
  B80:
    D.Release(2);
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B86, B97, B111, B119, B134, B136, B147, B153, B165, B179, B184, B194, B204;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      86: goto B86;
      97: goto B97;
      111: goto B111;
      119: goto B119;
      134: goto B134;
      136: goto B136;
      147: goto B147;
      153: goto B153;
      165: goto B165;
      179: goto B179;
      184: goto B184;
      194: goto B194;
      204: goto B204;
    else D.Trap('invalid continuation') end;
  B86:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(204); goto B204 end else begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Pool()+5;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 111;
    D.Invoke(D.Target(1),12);
    Exit;
  B111:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(136); goto B136 end else begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (11));
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 134;
    D.Invoke(D.Target(1),12);
    Exit;
  B134:
    D.Release(1);
    begin D.Step(136); goto B136 end;
  B136:
    v1 := D.Pool()+10;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 147;
    D.Enter(1,D.Frame^);
    Exit;
  B147:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    PC := 153;
    D.Enter(1,D.Frame^);
    Exit;
  B153:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Store(v6);
    D.ResultWord(3);
    PC := 165;
    D.Invoke(D.Target(1),12);
    Exit;
  B165:
    D.Release(4);
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Token(0,2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 179;
    D.Invoke(D.Target(2),5);
    Exit;
  B179:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(194); goto B194 end else begin D.Step(184); goto B184 end;
  B184:
    v1 := D.Pool()+15;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 194;
    D.Invoke(D.Target(1),12);
    Exit;
  B194:
    v1 := D.Pool()+16;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 204;
    D.Invoke(D.Target(1),12);
    Exit;
  B204:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B205, B215, B216, B221, B226, B230, B241, B261;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      205: goto B205;
      215: goto B215;
      216: goto B216;
      221: goto B221;
      226: goto B226;
      230: goto B230;
      241: goto B241;
      261: goto B261;
    else D.Trap('invalid continuation') end;
  B205:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(216); goto B216 end else begin D.Step(215); goto B215 end;
  B215:
    D.ReturnFrame();
    Exit;
  B216:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 4);
    if v2=0 then begin D.Step(226); goto B226 end else begin D.Step(221); goto B221 end;
  B221:
    D.Words[D.Global(5)] := 0;
    PC := 226;
    D.Invoke(D.Target(1),14);
    Exit;
  B226:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(241); goto B241 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Pool()+17;
    D.ResultWord(v2);
    D.ResultWord(17);
    PC := 241;
    D.Invoke(D.Target(1),15);
    Exit;
  B241:
    v1 := D.Pool()+22;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (1));
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v7) + (11));
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 261;
    D.Invoke(D.Target(1),12);
    Exit;
  B261:
    D.Release(2);
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B267, B277, B291, B305, B315;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      267: goto B267;
      277: goto B277;
      291: goto B291;
      305: goto B305;
      315: goto B315;
    else D.Trap('invalid continuation') end;
  B267:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(315); goto B315 end else begin D.Step(277); goto B277 end;
  B277:
    v1 := D.Pool()+25;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 291;
    D.Invoke(D.Target(1),12);
    Exit;
  B291:
    D.Release(1);
    D.Words[D.Global(5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 305;
    D.Invoke(D.Target(2),5);
    Exit;
  B305:
    v1 := D.Pool()+27;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 315;
    D.Invoke(D.Target(1),12);
    Exit;
  B315:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B316, B319, B327, B330;
  var v1: LongInt;
  begin
    case PC of
      316: goto B316;
      319: goto B319;
      327: goto B327;
      330: goto B330;
    else D.Trap('invalid continuation') end;
  B316:
    PC := 319;
    D.Invoke(D.Target(1),14);
    Exit;
  B319:
    v1 := D.Pool()+28;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 327;
    D.Invoke(D.Target(1),16);
    Exit;
  B327:
    D.Finished^ := True;
    Exit;
  B330:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B331, B336, B341, B347, B353, B359, B363, B367, B368, B371, B376, B389, B393, B395, B403, B407, B409, B412, B420, B423, B426, B430, B439, B444, B445, B448, B451, B454, B455, B456, B458, B464, B467, B475, B477, B481, B484, B494, B500, B506, B518, B525, B528, B538, B542;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      331: goto B331;
      336: goto B336;
      341: goto B341;
      347: goto B347;
      353: goto B353;
      359: goto B359;
      363: goto B363;
      367: goto B367;
      368: goto B368;
      371: goto B371;
      376: goto B376;
      389: goto B389;
      393: goto B393;
      395: goto B395;
      403: goto B403;
      407: goto B407;
      409: goto B409;
      412: goto B412;
      420: goto B420;
      423: goto B423;
      426: goto B426;
      430: goto B430;
      439: goto B439;
      444: goto B444;
      445: goto B445;
      448: goto B448;
      451: goto B451;
      454: goto B454;
      455: goto B455;
      456: goto B456;
      458: goto B458;
      464: goto B464;
      467: goto B467;
      475: goto B475;
      477: goto B477;
      481: goto B481;
      484: goto B484;
      494: goto B494;
      500: goto B500;
      506: goto B506;
      518: goto B518;
      525: goto B525;
      528: goto B528;
      538: goto B538;
      542: goto B542;
    else D.Trap('invalid continuation') end;
  B331:
    D.Words[D.Global(4)] := 2147483520;
    PC := 336;
    D.Invoke(D.Target(5),3);
    Exit;
  B336:
    D.ResultWord(99);
    PC := 341;
    D.Invoke(D.Target(5),4);
    Exit;
  B341:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    D.ResultWord(118);
    PC := 347;
    D.Invoke(D.Target(5),4);
    Exit;
  B347:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    D.ResultWord(105);
    PC := 353;
    D.Invoke(D.Target(5),4);
    Exit;
  B353:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    D.ResultWord(116);
    PC := 359;
    D.Invoke(D.Target(5),4);
    Exit;
  B359:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    PC := 363;
    D.Invoke(D.Target(5),6);
    Exit;
  B363:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(371); goto B371 end else begin D.Step(367); goto B367 end;
  B367:
    PC := 368;
    D.Enter(6,D.Frame^);
    Exit;
  B368:
    D.Finished^ := True;
    Exit;
  B371:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 376;
    D.Invoke(D.Target(5),1);
    Exit;
  B376:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Global(2)];
    v4 := D.Pool()+35;
    D.ResultWord(v3);
    D.ResultWord(15);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 389;
    D.Invoke(D.Target(6),5);
    Exit;
  B389:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 393;
    D.Invoke(D.Target(7),1);
    Exit;
  B393:
    v1 := D.Argument();
    if v1=0 then begin D.Step(409); goto B409 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.ExternalWord(D.Target(7),2);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 403;
    D.Invoke(D.Target(1),16);
    Exit;
  B403:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B407:
    begin D.Step(542); goto B542 end;
  B409:
    v1 := D.Words[D.Global(8)];
    if v1=0 then begin D.Step(439); goto B439 end else begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Pool()+37;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 420;
    D.Invoke(D.Target(1),36);
    Exit;
  B420:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(426); goto B426 end else begin D.Step(423); goto B423 end;
  B423:
    D.Finished^ := True;
    Exit;
  B426:
    D.ResultWord(4);
    PC := 430;
    D.Invoke(D.Target(2),10);
    Exit;
  B430:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(3)];
    D.ForwardWords(v2,v3,4);
    begin D.Step(445); goto B445 end;
  B439:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 444;
    D.Invoke(D.Target(3),1);
    Exit;
  B444:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    begin D.Step(445); goto B445 end;
  B445:
    v1 := D.Words[D.Global(8)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(456); goto B456 end end else begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Words[D.Global(10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(456); goto B456 end end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Global(9)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(455); goto B455 end end else begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    begin D.Step(455); goto B455 end;
  B455:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Argument();
    if v1=0 then begin D.Step(481); goto B481 end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 464;
    D.Invoke(D.Target(4),1);
    Exit;
  B464:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(481); goto B481 end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Pool()+42;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 475;
    D.Invoke(D.Target(1),36);
    Exit;
  B475:
    v1 := D.Argument();
    if v1=0 then begin D.Step(481); goto B481 end else begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 481;
    D.Invoke(D.Target(3),3);
    Exit;
  B481:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(525); goto B525 end else begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Pool()+48;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    PC := 494;
    D.Enter(1,D.Frame^);
    Exit;
  B494:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v4);
    PC := 500;
    D.Enter(1,D.Frame^);
    Exit;
  B500:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(1);
    PC := 506;
    D.Invoke(D.Target(1),12);
    Exit;
  B506:
    D.Release(2);
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 518;
    D.Invoke(D.Target(2),5);
    Exit;
  B518:
    v1 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 525;
    D.Invoke(D.Target(1),16);
    Exit;
  B525:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(538); goto B538 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 538;
    D.Invoke(D.Target(2),5);
    Exit;
  B538:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 542;
    D.Invoke(D.Target(7),2);
    Exit;
  B542:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..28: Routine1;
    39..80: Routine2;
    86..204: Routine3;
    205..261: Routine4;
    267..315: Routine5;
    316..330: Routine6;
    331..542: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
