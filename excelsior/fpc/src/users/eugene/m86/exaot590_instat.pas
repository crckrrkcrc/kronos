unit ExAot590_inStat;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inStat.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init590(var Image: TCodeModule);
procedure Run590(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init590(var Image: TCodeModule);
  const DataBytes: array[0..907] of Byte = (
    105,110,83,116,97,116,0,0,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,0,0,0,105,108,108,101,
    103,97,108,32,116,121,112,101,0,0,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,
    58,1,0,0,64,1,0,0,70,1,0,0,76,1,0,0,108,101,102,116,32,115,105,122,101,32,108,101,115,115,32,116,
    104,101,110,32,114,105,103,104,116,32,111,110,101,0,0,0,99,97,108,108,94,46,108,61,78,73,76,0,109,117,115,116,
    32,98,101,32,112,114,111,99,101,100,117,114,101,32,111,114,32,105,110,108,105,110,101,0,99,97,115,101,32,119,105,116,
    104,111,117,116,32,101,108,115,101,0,0,0,108,97,98,101,108,32,97,108,114,101,97,100,121,32,101,120,105,115,116,0,
    116,111,111,32,108,97,114,103,101,32,108,97,98,101,108,115,32,114,97,110,103,101,0,0,232,14,0,0,243,14,0,0,
    20,15,0,0,254,14,0,0,162,14,0,0,173,14,0,0,206,14,0,0,184,14,0,0,25,16,0,0,25,16,0,0,
    175,16,0,0,175,16,0,0,175,16,0,0,175,16,0,0,175,16,0,0,116,16,0,0,109,117,115,116,32,98,101,32,
    112,114,111,99,101,100,117,114,101,0,0,0,109,117,115,116,32,98,101,32,100,121,110,97,114,114,32,111,114,32,112,111,
    105,110,116,101,114,0,0,0,103,101,110,32,114,101,115,105,122,101,58,32,109,117,115,116,32,98,101,32,100,121,110,97,
    114,114,0,0,109,117,115,116,32,98,101,32,100,121,110,97,114,114,32,111,114,32,112,111,105,110,116,101,114,0,0,0,
    149,19,0,0,7,20,0,0,118,19,0,0,7,20,0,0,7,20,0,0,7,20,0,0,7,20,0,0,7,20,0,0,
    7,20,0,0,7,20,0,0,7,20,0,0,7,20,0,0,7,20,0,0,7,20,0,0,253,19,0,0,7,20,0,0,
    7,20,0,0,7,20,0,0,7,20,0,0,7,20,0,0,7,20,0,0,7,20,0,0,7,20,0,0,253,19,0,0,
    253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,
    253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,
    253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,
    253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,
    253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,253,19,0,0,
    253,19,0,0,159,19,0,0,122,19,0,0,7,20,0,0,134,19,0,0,179,19,0,0,174,19,0,0,253,19,0,0,
    183,19,0,0,210,19,0,0,188,19,0,0,193,19,0,0,155,19,0,0,215,19,0,0,221,19,0,0,253,19,0,0,
    7,20,0,0,198,19,0,0,204,19,0,0,7,20,0,0,232,19,0,0,227,19,0,0,237,19,0,0,247,19,0,0,
    242,19,0,0,37,115,0,0,88,23,0,0,249,22,0,0,156,0,0,0,228,0,0,0,95,19,0,0,8,1,0,0,
    93,1,0,0,198,1,0,0,220,1,0,0,248,1,0,0,88,2,0,0,212,3,0,0,0,4,0,0,121,4,0,0,
    169,4,0,0,26,6,0,0,44,7,0,0,129,8,0,0,212,8,0,0,116,10,0,0,40,11,0,0,26,13,0,0,
    85,11,0,0,174,12,0,0,110,14,0,0,24,15,0,0,250,15,0,0,186,16,0,0,249,16,0,0,90,17,0,0,
    195,17,0,0,75,18,0,0,220,18,0,0,8,19,0,0,38,20,0,0,27,21,0,0,156,20,0,0,84,22,0,0,
    143,22,0,0,6,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inStat'; Path := Name+'.pas';
    Pool := 186; Procs := 39; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 23; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 580;
    Imports[1].Target := 583;
    Imports[2].Target := 585;
    Imports[3].Target := 586;
    Imports[4].Target := 581;
    Imports[5].Target := 591;
    Imports[6].Target := 232;
    Imports[7].Target := 587;
    Imports[8].Target := 862;
    Imports[9].Target := 234;
    Imports[10].Target := 231;
    Imports[11].Target := 226;
    Imports[12].Target := 7;
    Imports[13].Target := 35;
    Imports[14].Target := 227;
  end end;

procedure Run590(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B156, B166, B172, B176, B178, B196, B200, B220, B222, B227;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      156: goto B156;
      166: goto B166;
      172: goto B172;
      176: goto B176;
      178: goto B178;
      196: goto B196;
      200: goto B200;
      220: goto B220;
      222: goto B222;
      227: goto B227;
    else D.Trap('invalid continuation') end;
  B156:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(176); goto B176 end end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(176); goto B176 end end else begin D.Step(172); goto B172 end;
  B172:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Argument();
    if v1=0 then begin D.Step(200); goto B200 end else begin D.Step(178); goto B178 end;
  B178:
    v1 := D.Words[D.Global(2)];
    v2 := SarLongInt(v1,12 and 31);
    D.Store(v2);
    v3 := D.Words[D.Global(2)];
    v4 := v3 and (4095);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(1),10);
    D.Store(v9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 196;
    D.IndirectCall();
    Exit;
  B196:
    D.Release(1);
    begin D.Step(222); goto B222 end;
  B200:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := SarLongInt(v2,12 and 31);
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := v5 and (4095);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.ExternalWord(D.Target(1),10);
    D.Store(v11);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 220;
    D.IndirectCall();
    Exit;
  B220:
    D.Release(1);
    begin D.Step(222); goto B222 end;
  B222:
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B227:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B228, B238, B239, B245, B246, B252, B253, B263;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      228: goto B228;
      238: goto B238;
      239: goto B239;
      245: goto B245;
      246: goto B246;
      252: goto B252;
      253: goto B253;
      263: goto B263;
    else D.Trap('invalid continuation') end;
  B228:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(239); goto B239 end else begin D.Step(238); goto B238 end;
  B238:
    D.ReturnFrame();
    Exit;
  B239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(246); goto B246 end else begin D.Step(245); goto B245 end;
  B245:
    D.ReturnFrame();
    Exit;
  B246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(253); goto B253 end else begin D.Step(252); goto B252 end;
  B252:
    D.ReturnFrame();
    Exit;
  B253:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 263;
    D.Enter(2,D.Frame^);
    Exit;
  B263:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B264, B280, B285, B291, B311, B314, B320, B326, B332, B338, B342, B347;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      264: goto B264;
      280: goto B280;
      285: goto B285;
      291: goto B291;
      311: goto B311;
      314: goto B314;
      320: goto B320;
      326: goto B326;
      332: goto B332;
      338: goto B338;
      342: goto B342;
      347: goto B347;
    else D.Trap('invalid continuation') end;
  B264:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+16;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(347); goto B347 end else begin D.Step(285); goto B285 end;
  B285:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(342); goto B342 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (12));
    v9 := Ord((v8>=0) and (v8<=3));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(338); goto B338 end else begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B314:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(342); goto B342 end;
  B320:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],4);
    begin D.Step(342); goto B342 end;
  B326:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],8);
    begin D.Step(342); goto B342 end;
  B332:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],4);
    begin D.Step(342); goto B342 end;
  B338:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(280); goto B280 end;
  B347:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B349, B358, B361, B364, B380, B383, B387, B402, B415, B452;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      349: goto B349;
      358: goto B358;
      361: goto B361;
      364: goto B364;
      380: goto B380;
      383: goto B383;
      387: goto B387;
      402: goto B402;
      415: goto B415;
      452: goto B452;
    else D.Trap('invalid continuation') end;
  B349:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(361); goto B361 end else begin D.Step(358); goto B358 end;
  B358:
    D.Trap('TRAP 72');
    Exit;
  B361:
    PC := 364;
    D.Invoke(D.Target(10),1);
    Exit;
  B364:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 380;
    D.Invoke(D.Target(14),2);
    Exit;
  B380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(452); goto B452 end else begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(402); goto B402 end else begin D.Step(387); goto B387 end;
  B387:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(10),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 10;
    begin D.Step(415); goto B415 end;
  B402:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(10),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 11;
    begin D.Step(415); goto B415 end;
  B415:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(10),10);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.ExternalWord(D.Target(10),9);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.ExternalWord(D.Target(10),10);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v7) shl (2 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+2)];
    D.Words[D.Check(Int64(v5)+1)] := v11;
    v12 := D.ExternalWord(D.Target(10),9);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.ExternalWord(D.Target(10),10);
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := LongInt(Cardinal(v13) shl (2 and 31));
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.Check(Int64(v16)+2)] := 0;
    begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B454, B460, B465, B466, B471, B475;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      454: goto B454;
      460: goto B460;
      465: goto B465;
      466: goto B466;
      471: goto B471;
      475: goto B475;
    else D.Trap('invalid continuation') end;
  B454:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(466); goto B466 end else begin D.Step(460); goto B460 end;
  B460:
    D.ResultWord(204);
    PC := 465;
    D.Invoke(D.Target(9),1);
    Exit;
  B465:
    D.ReturnFrame();
    Exit;
  B466:
    D.ResultWord(205);
    PC := 471;
    D.Invoke(D.Target(9),1);
    Exit;
  B471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 475;
    D.Invoke(D.Target(9),1);
    Exit;
  B475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B476, B482, B493, B498, B503;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      476: goto B476;
      482: goto B482;
      493: goto B493;
      498: goto B498;
      503: goto B503;
    else D.Trap('invalid continuation') end;
  B476:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(184);
    PC := 482;
    D.Invoke(D.Target(9),1);
    Exit;
  B482:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    v3 := LongInt(Int64(19456) + (v2));
    D.ResultWord(v3);
    PC := 493;
    D.Invoke(D.Target(9),2);
    Exit;
  B493:
    D.ResultWord(205);
    PC := 498;
    D.Invoke(D.Target(9),1);
    Exit;
  B498:
    D.ResultWord(33);
    PC := 503;
    D.Invoke(D.Target(9),1);
    Exit;
  B503:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B504, B515, B523, B543, B544, B552, B558, B560, B584, B593, B599;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      504: goto B504;
      515: goto B515;
      523: goto B523;
      543: goto B543;
      544: goto B544;
      552: goto B552;
      558: goto B558;
      560: goto B560;
      584: goto B584;
      593: goto B593;
      599: goto B599;
    else D.Trap('invalid continuation') end;
  B504:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),12);
    if v3=0 then begin D.Step(599); goto B599 end else begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 25);
    if v4=0 then begin D.Step(544); goto B544 end else begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Global(6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 543;
    D.Invoke(D.Target(11),20);
    Exit;
  B543:
    D.ReturnFrame();
    Exit;
  B544:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 22);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(558); goto B558 end end else begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 17);
    D.ResultWord(v4);
    begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Argument();
    if v1=0 then begin D.Step(599); goto B599 end else begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.ExternalWord(D.Target(10),9);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.ExternalWord(D.Target(10),10);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Cardinal(v5) shl (2 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    D.ForwardWords(v2,v8,4);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 584;
    D.Invoke(D.Target(11),20);
    Exit;
  B584:
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 593;
    D.Invoke(D.Target(14),1);
    Exit;
  B593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 599;
    D.Invoke(D.Target(11),20);
    Exit;
  B599:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B600, B616, B624, B630, B636, B639, B642, B647, B653, B659, B666, B667, B674, B680, B681, B687, B693, B698, B701, B704, B709, B716, B717, B725, B730, B738, B745, B755, B759, B764, B768, B773, B774, B779, B784, B787, B794, B801, B810, B814, B819, B823, B829, B832, B836, B841, B845, B848, B849, B854, B859, B867, B872, B881, B885, B890, B894, B898, B903, B907, B912, B913, B918, B925, B932, B941, B945, B950, B954, B960, B963, B967, B972, B976, B979;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      600: goto B600;
      616: goto B616;
      624: goto B624;
      630: goto B630;
      636: goto B636;
      639: goto B639;
      642: goto B642;
      647: goto B647;
      653: goto B653;
      659: goto B659;
      666: goto B666;
      667: goto B667;
      674: goto B674;
      680: goto B680;
      681: goto B681;
      687: goto B687;
      693: goto B693;
      698: goto B698;
      701: goto B701;
      704: goto B704;
      709: goto B709;
      716: goto B716;
      717: goto B717;
      725: goto B725;
      730: goto B730;
      738: goto B738;
      745: goto B745;
      755: goto B755;
      759: goto B759;
      764: goto B764;
      768: goto B768;
      773: goto B773;
      774: goto B774;
      779: goto B779;
      784: goto B784;
      787: goto B787;
      794: goto B794;
      801: goto B801;
      810: goto B810;
      814: goto B814;
      819: goto B819;
      823: goto B823;
      829: goto B829;
      832: goto B832;
      836: goto B836;
      841: goto B841;
      845: goto B845;
      848: goto B848;
      849: goto B849;
      854: goto B854;
      859: goto B859;
      867: goto B867;
      872: goto B872;
      881: goto B881;
      885: goto B885;
      890: goto B890;
      894: goto B894;
      898: goto B898;
      903: goto B903;
      907: goto B907;
      912: goto B912;
      913: goto B913;
      918: goto B918;
      925: goto B925;
      932: goto B932;
      941: goto B941;
      945: goto B945;
      950: goto B950;
      954: goto B954;
      960: goto B960;
      963: goto B963;
      967: goto B967;
      972: goto B972;
      976: goto B976;
      979: goto B979;
    else D.Trap('invalid continuation') end;
  B600:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 616;
    D.Invoke(D.Target(10),14);
    Exit;
  B616:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(681); goto B681 end else begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.ResultWord(0); begin D.Step(636); goto B636 end end else begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(272) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(642); goto B642 end else begin D.Step(639); goto B639 end;
  B639:
    D.Trap('TRAP 72');
    Exit;
  B642:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 647;
    D.Invoke(D.Target(13),2);
    Exit;
  B647:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(667); goto B667 end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(667); goto B667 end else begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 666;
    D.Invoke(D.Target(11),20);
    Exit;
  B666:
    D.ReturnFrame();
    Exit;
  B667:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 674;
    D.Invoke(D.Target(12),1);
    Exit;
  B674:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 680;
    D.Invoke(D.Target(12),4);
    Exit;
  B680:
    D.ReturnFrame();
    Exit;
  B681:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(159) shr (v1 and 31)));
    if v2=0 then begin D.Step(717); goto B717 end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.ResultWord(0); begin D.Step(698); goto B698 end end else begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(698); goto B698 end;
  B698:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(704); goto B704 end else begin D.Step(701); goto B701 end;
  B701:
    D.Trap('TRAP 72');
    Exit;
  B704:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 709;
    D.Invoke(D.Target(13),2);
    Exit;
  B709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 716;
    D.Invoke(D.Target(11),20);
    Exit;
  B716:
    D.ReturnFrame();
    Exit;
  B717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(849); goto B849 end else begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 730;
    D.Invoke(D.Target(14),11);
    Exit;
  B730:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(774); goto B774 end else begin D.Step(738); goto B738 end;
  B738:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(755); goto B755 end else begin D.Step(745); goto B745 end;
  B745:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+20;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 755;
    D.Enter(2,D.Frame^);
    Exit;
  B755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 759;
    D.Invoke(D.Target(11),21);
    Exit;
  B759:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 764;
    D.Invoke(D.Target(14),19);
    Exit;
  B764:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 768;
    D.Invoke(D.Target(11),21);
    Exit;
  B768:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 773;
    D.Invoke(D.Target(11),27);
    Exit;
  B773:
    D.ReturnFrame();
    Exit;
  B774:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 779;
    D.Invoke(D.Target(11),18);
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 784;
    D.Invoke(D.Target(11),18);
    Exit;
  B784:
    PC := 787;
    D.Invoke(D.Target(11),10);
    Exit;
  B787:
    v1 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 794;
    D.Invoke(D.Target(11),6);
    Exit;
  B794:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    PC := 801;
    D.Invoke(D.Target(11),10);
    Exit;
  B801:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(115);
    PC := 810;
    D.Invoke(D.Target(9),1);
    Exit;
  B810:
    D.ResultWord(2);
    PC := 814;
    D.Invoke(D.Target(9),1);
    Exit;
  B814:
    D.ResultWord(205);
    PC := 819;
    D.Invoke(D.Target(9),1);
    Exit;
  B819:
    D.ResultWord(4);
    PC := 823;
    D.Invoke(D.Target(9),1);
    Exit;
  B823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(832); goto B832 end else begin D.Step(829); goto B829 end;
  B829:
    PC := 832;
    D.Invoke(D.Target(11),10);
    Exit;
  B832:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 836;
    D.Invoke(D.Target(11),21);
    Exit;
  B836:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 841;
    D.Invoke(D.Target(14),19);
    Exit;
  B841:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 845;
    D.Invoke(D.Target(11),21);
    Exit;
  B845:
    PC := 848;
    D.Invoke(D.Target(11),28);
    Exit;
  B848:
    D.ReturnFrame();
    Exit;
  B849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 854;
    D.Invoke(D.Target(11),18);
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 859;
    D.Invoke(D.Target(14),11);
    Exit;
  B859:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(913); goto B913 end else begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 872;
    D.Invoke(D.Target(11),6);
    Exit;
  B872:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(115);
    PC := 881;
    D.Invoke(D.Target(9),1);
    Exit;
  B881:
    D.ResultWord(2);
    PC := 885;
    D.Invoke(D.Target(9),1);
    Exit;
  B885:
    D.ResultWord(205);
    PC := 890;
    D.Invoke(D.Target(9),1);
    Exit;
  B890:
    D.ResultWord(4);
    PC := 894;
    D.Invoke(D.Target(9),1);
    Exit;
  B894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 898;
    D.Invoke(D.Target(11),21);
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 903;
    D.Invoke(D.Target(14),19);
    Exit;
  B903:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 907;
    D.Invoke(D.Target(11),21);
    Exit;
  B907:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 912;
    D.Invoke(D.Target(11),27);
    Exit;
  B912:
    D.ReturnFrame();
    Exit;
  B913:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 918;
    D.Invoke(D.Target(11),18);
    Exit;
  B918:
    v1 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 925;
    D.Invoke(D.Target(11),6);
    Exit;
  B925:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    PC := 932;
    D.Invoke(D.Target(11),10);
    Exit;
  B932:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(115);
    PC := 941;
    D.Invoke(D.Target(9),1);
    Exit;
  B941:
    D.ResultWord(2);
    PC := 945;
    D.Invoke(D.Target(9),1);
    Exit;
  B945:
    D.ResultWord(205);
    PC := 950;
    D.Invoke(D.Target(9),1);
    Exit;
  B950:
    D.ResultWord(4);
    PC := 954;
    D.Invoke(D.Target(9),1);
    Exit;
  B954:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(963); goto B963 end else begin D.Step(960); goto B960 end;
  B960:
    PC := 963;
    D.Invoke(D.Target(11),10);
    Exit;
  B963:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 967;
    D.Invoke(D.Target(11),21);
    Exit;
  B967:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 972;
    D.Invoke(D.Target(14),19);
    Exit;
  B972:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 976;
    D.Invoke(D.Target(11),21);
    Exit;
  B976:
    PC := 979;
    D.Invoke(D.Target(11),28);
    Exit;
  B979:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B980, B995, B1001, B1007, B1018, B1023;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      980: goto B980;
      995: goto B995;
      1001: goto B1001;
      1007: goto B1007;
      1018: goto B1018;
      1023: goto B1023;
    else D.Trap('invalid continuation') end;
  B980:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 995;
    D.Invoke(D.Target(14),19);
    Exit;
  B995:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1001;
    D.Invoke(D.Target(14),11);
    Exit;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(11) shr (v2 and 31)));
    if v3=0 then begin D.Step(1018); goto B1018 end else begin D.Step(1007); goto B1007 end;
  B1007:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1018;
    D.Enter(2,D.Frame^);
    Exit;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1023;
    D.Enter(10,D.Frame^);
    Exit;
  B1023:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1024, B1030, B1036, B1041, B1057, B1062, B1067, B1071, B1076, B1077, B1082, B1086, B1087, B1103, B1108, B1113, B1119, B1120, B1125, B1129, B1134, B1135, B1140, B1144;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1024: goto B1024;
      1030: goto B1030;
      1036: goto B1036;
      1041: goto B1041;
      1057: goto B1057;
      1062: goto B1062;
      1067: goto B1067;
      1071: goto B1071;
      1076: goto B1076;
      1077: goto B1077;
      1082: goto B1082;
      1086: goto B1086;
      1087: goto B1087;
      1103: goto B1103;
      1108: goto B1108;
      1113: goto B1113;
      1119: goto B1119;
      1120: goto B1120;
      1125: goto B1125;
      1129: goto B1129;
      1134: goto B1134;
      1135: goto B1135;
      1140: goto B1140;
      1144: goto B1144;
    else D.Trap('invalid continuation') end;
  B1024:
    D.Reserve(1);
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    PC := 1030;
    D.Enter(5,D.Frame^);
    Exit;
  B1030:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(139);
    PC := 1036;
    D.Invoke(D.Target(9),1);
    Exit;
  B1036:
    D.ResultWord(229);
    PC := 1041;
    D.Invoke(D.Target(9),1);
    Exit;
  B1041:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+5)];
    if v8=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1057); goto B1057 end;
  B1057:
    D.ResultWord(93);
    PC := 1062;
    D.Invoke(D.Target(9),1);
    Exit;
  B1062:
    D.ResultWord(31);
    PC := 1067;
    D.Invoke(D.Target(9),1);
    Exit;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1077); goto B1077 end else begin D.Step(1071); goto B1071 end;
  B1071:
    D.ResultWord(203);
    PC := 1076;
    D.Invoke(D.Target(9),1);
    Exit;
  B1076:
    D.ReturnFrame();
    Exit;
  B1077:
    D.ResultWord(202);
    PC := 1082;
    D.Invoke(D.Target(9),1);
    Exit;
  B1082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1086;
    D.Invoke(D.Target(9),2);
    Exit;
  B1086:
    D.ReturnFrame();
    Exit;
  B1087:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if v8=0 then begin D.Step(1120); goto B1120 end else begin D.Step(1103); goto B1103 end;
  B1103:
    D.ResultWord(93);
    PC := 1108;
    D.Invoke(D.Target(9),1);
    Exit;
  B1108:
    D.ResultWord(194);
    PC := 1113;
    D.Invoke(D.Target(9),1);
    Exit;
  B1113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1119;
    D.Invoke(D.Target(9),2);
    Exit;
  B1119:
    D.ReturnFrame();
    Exit;
  B1120:
    D.ResultWord(93);
    PC := 1125;
    D.Invoke(D.Target(9),1);
    Exit;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1135); goto B1135 end else begin D.Step(1129); goto B1129 end;
  B1129:
    D.ResultWord(195);
    PC := 1134;
    D.Invoke(D.Target(9),1);
    Exit;
  B1134:
    D.ReturnFrame();
    Exit;
  B1135:
    D.ResultWord(194);
    PC := 1140;
    D.Invoke(D.Target(9),1);
    Exit;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1144;
    D.Invoke(D.Target(9),2);
    Exit;
  B1144:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1145, B1162, B1170, B1176, B1182, B1185, B1186, B1189, B1192;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1145: goto B1145;
      1162: goto B1162;
      1170: goto B1170;
      1176: goto B1176;
      1182: goto B1182;
      1185: goto B1185;
      1186: goto B1186;
      1189: goto B1189;
      1192: goto B1192;
    else D.Trap('invalid continuation') end;
  B1145:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1162); goto B1162 end;
  B1162:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1170;
    D.Invoke(D.Target(14),10);
    Exit;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1176;
    D.Invoke(D.Target(13),2);
    Exit;
  B1176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1182;
    D.Invoke(D.Target(11),18);
    Exit;
  B1182:
    PC := 1185;
    D.Invoke(D.Target(11),14);
    Exit;
  B1185:
    PC := 1186;
    D.Enter(12,D.Frame^);
    Exit;
  B1186:
    PC := 1189;
    D.Invoke(D.Target(8),1);
    Exit;
  B1189:
    PC := 1192;
    D.Invoke(D.Target(8),3);
    Exit;
  B1192:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1193, B1218, B1221, B1223, B1229, B1237, B1249, B1259, B1262, B1267, B1277, B1279, B1286, B1291, B1298, B1303, B1307, B1309, B1326, B1329, B1334, B1340, B1346, B1349, B1355, B1366, B1371, B1378, B1386, B1391, B1396, B1401, B1403, B1420, B1425, B1428, B1434, B1444, B1449, B1455, B1457, B1474, B1479, B1485, B1490, B1495, B1500, B1502, B1519, B1524, B1526, B1531, B1533, B1538, B1543, B1545, B1555, B1561;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1193: goto B1193;
      1218: goto B1218;
      1221: goto B1221;
      1223: goto B1223;
      1229: goto B1229;
      1237: goto B1237;
      1249: goto B1249;
      1259: goto B1259;
      1262: goto B1262;
      1267: goto B1267;
      1277: goto B1277;
      1279: goto B1279;
      1286: goto B1286;
      1291: goto B1291;
      1298: goto B1298;
      1303: goto B1303;
      1307: goto B1307;
      1309: goto B1309;
      1326: goto B1326;
      1329: goto B1329;
      1334: goto B1334;
      1340: goto B1340;
      1346: goto B1346;
      1349: goto B1349;
      1355: goto B1355;
      1366: goto B1366;
      1371: goto B1371;
      1378: goto B1378;
      1386: goto B1386;
      1391: goto B1391;
      1396: goto B1396;
      1401: goto B1401;
      1403: goto B1403;
      1420: goto B1420;
      1425: goto B1425;
      1428: goto B1428;
      1434: goto B1434;
      1444: goto B1444;
      1449: goto B1449;
      1455: goto B1455;
      1457: goto B1457;
      1474: goto B1474;
      1479: goto B1479;
      1485: goto B1485;
      1490: goto B1490;
      1495: goto B1495;
      1500: goto B1500;
      1502: goto B1502;
      1519: goto B1519;
      1524: goto B1524;
      1526: goto B1526;
      1531: goto B1531;
      1533: goto B1533;
      1538: goto B1538;
      1543: goto B1543;
      1545: goto B1545;
      1555: goto B1555;
      1561: goto B1561;
    else D.Trap('invalid continuation') end;
  B1193:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 26);
    if v7=0 then begin D.Step(1221); goto B1221 end else begin D.Step(1218); goto B1218 end;
  B1218:
    D.Trap('TRAP 72');
    Exit;
  B1221:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1223); goto B1223 end;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1561); goto B1561 end else begin D.Step(1229); goto B1229 end;
  B1229:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 73);
    if v3=0 then begin D.Step(1555); goto B1555 end else begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v6 <> 6);
    if v7=0 then begin D.Step(1259); goto B1259 end else begin D.Step(1249); goto B1249 end;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1259;
    D.Enter(2,D.Frame^);
    Exit;
  B1259:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1279); goto B1279 end else begin D.Step(1267); goto B1267 end;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1277;
    D.Enter(2,D.Frame^);
    Exit;
  B1277:
    begin D.Step(1262); goto B1262 end;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    if v3=0 then begin D.Step(1291); goto B1291 end else begin D.Step(1286); goto B1286 end;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1262); goto B1262 end;
  B1291:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    if v3=0 then begin D.Step(1303); goto B1303 end else begin D.Step(1298); goto B1298 end;
  B1298:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1262); goto B1262 end;
  B1303:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1307;
    D.Invoke(D.Target(10),10);
    Exit;
  B1307:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1403); goto B1403 end else begin D.Step(1309); goto B1309 end;
  B1309:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 14);
    if v8=0 then begin D.Step(1329); goto B1329 end else begin D.Step(1326); goto B1326 end;
  B1326:
    D.Trap('TRAP 72');
    Exit;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1334;
    D.Invoke(D.Target(14),11);
    Exit;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1340;
    D.Invoke(D.Target(14),10);
    Exit;
  B1340:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1346); goto B1346 end;
  B1346:
    D.Trap('TRAP 72');
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1355); goto B1355 end;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdDiv);
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(1386); goto B1386 end;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1371;
    D.Invoke(D.Target(11),18);
    Exit;
  B1371:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    PC := 1378;
    D.Invoke(D.Target(11),26);
    Exit;
  B1378:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(2);
    D.ResultWord(v2);
    PC := 1386;
    D.Invoke(D.Target(11),6);
    Exit;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1391;
    D.Invoke(D.Target(11),24);
    Exit;
  B1391:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1396;
    D.Invoke(D.Target(14),13);
    Exit;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1401;
    D.Invoke(D.Target(11),24);
    Exit;
  B1401:
    begin D.Step(1555); goto B1555 end;
  B1403:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 12);
    if v8=0 then begin D.Step(1457); goto B1457 end else begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1425;
    D.Invoke(D.Target(14),10);
    Exit;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1428;
    D.Enter(3,D.Frame^);
    Exit;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 2);
    if v3=0 then begin D.Step(1444); goto B1444 end else begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1444;
    D.Enter(2,D.Frame^);
    Exit;
  B1444:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1449;
    D.Invoke(D.Target(13),2);
    Exit;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1455;
    D.Invoke(D.Target(11),24);
    Exit;
  B1455:
    begin D.Step(1555); goto B1555 end;
  B1457:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 13);
    if v8=0 then begin D.Step(1502); goto B1502 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1479;
    D.Invoke(D.Target(13),2);
    Exit;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1495); goto B1495 end else begin D.Step(1485); goto B1485 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1490;
    D.Invoke(D.Target(14),2);
    Exit;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1495;
    D.Invoke(D.Target(12),4);
    Exit;
  B1495:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1500;
    D.Invoke(D.Target(11),24);
    Exit;
  B1500:
    begin D.Step(1555); goto B1555 end;
  B1502:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 15);
    if v8=0 then begin D.Step(1545); goto B1545 end else begin D.Step(1519); goto B1519 end;
  B1519:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1524;
    D.Invoke(D.Target(10),10);
    Exit;
  B1524:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1526); goto B1526 end;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1531;
    D.Invoke(D.Target(14),18);
    Exit;
  B1531:
    begin D.Step(1538); goto B1538 end;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1538;
    D.Invoke(D.Target(14),12);
    Exit;
  B1538:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1543;
    D.Invoke(D.Target(11),24);
    Exit;
  B1543:
    begin D.Step(1555); goto B1555 end;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1555;
    D.Enter(2,D.Frame^);
    Exit;
  B1555:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1223); goto B1223 end;
  B1561:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1562, B1573, B1576, B1591, B1609, B1612, B1617, B1620, B1628, B1631, B1636, B1641, B1646, B1647, B1662, B1677, B1680, B1701, B1704, B1711, B1716, B1718, B1723, B1728, B1733, B1737, B1739, B1744, B1749, B1753, B1764, B1769, B1774, B1779, B1783, B1792, B1797, B1802, B1807, B1811, B1814, B1835;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1562: goto B1562;
      1573: goto B1573;
      1576: goto B1576;
      1591: goto B1591;
      1609: goto B1609;
      1612: goto B1612;
      1617: goto B1617;
      1620: goto B1620;
      1628: goto B1628;
      1631: goto B1631;
      1636: goto B1636;
      1641: goto B1641;
      1646: goto B1646;
      1647: goto B1647;
      1662: goto B1662;
      1677: goto B1677;
      1680: goto B1680;
      1701: goto B1701;
      1704: goto B1704;
      1711: goto B1711;
      1716: goto B1716;
      1718: goto B1718;
      1723: goto B1723;
      1728: goto B1728;
      1733: goto B1733;
      1737: goto B1737;
      1739: goto B1739;
      1744: goto B1744;
      1749: goto B1749;
      1753: goto B1753;
      1764: goto B1764;
      1769: goto B1769;
      1774: goto B1774;
      1779: goto B1779;
      1783: goto B1783;
      1792: goto B1792;
      1797: goto B1797;
      1802: goto B1802;
      1807: goto B1807;
      1811: goto B1811;
      1814: goto B1814;
      1835: goto B1835;
    else D.Trap('invalid continuation') end;
  B1562:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(1576); goto B1576 end else begin D.Step(1573); goto B1573 end;
  B1573:
    D.Trap('TRAP 72');
    Exit;
  B1576:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1591); goto B1591 end;
  B1591:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(1612); goto B1612 end else begin D.Step(1609); goto B1609 end;
  B1609:
    D.Trap('TRAP 72');
    Exit;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1620); goto B1620 end else begin D.Step(1617); goto B1617 end;
  B1617:
    D.Trap('TRAP 72');
    Exit;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 65532);
    if v3=0 then begin D.Step(1631); goto B1631 end else begin D.Step(1628); goto B1628 end;
  B1628:
    D.Trap('TRAP 72');
    Exit;
  B1631:
    D.ResultWord(255);
    PC := 1636;
    D.Invoke(D.Target(9),1);
    Exit;
  B1636:
    D.ResultWord(30);
    PC := 1641;
    D.Invoke(D.Target(9),1);
    Exit;
  B1641:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 1646;
    D.Invoke(D.Target(9),2);
    Exit;
  B1646:
    D.ReturnFrame();
    Exit;
  B1647:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if v7=0 then begin D.Step(1811); goto B1811 end else begin D.Step(1662); goto B1662 end;
  B1662:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then begin D.Step(1680); goto B1680 end else begin D.Step(1677); goto B1677 end;
  B1677:
    D.Trap('TRAP 72');
    Exit;
  B1680:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (3 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(5)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := Ord(v8 > v10);
    if v11=0 then begin D.Step(1704); goto B1704 end else begin D.Step(1701); goto B1701 end;
  B1701:
    D.Trap('TRAP 72');
    Exit;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1711); goto B1711 end;
  B1711:
    D.ResultWord(85);
    PC := 1716;
    D.Invoke(D.Target(9),1);
    Exit;
  B1716:
    begin D.Step(1811); goto B1811 end;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1739); goto B1739 end else begin D.Step(1723); goto B1723 end;
  B1723:
    D.ResultWord(255);
    PC := 1728;
    D.Invoke(D.Target(9),1);
    Exit;
  B1728:
    D.ResultWord(118);
    PC := 1733;
    D.Invoke(D.Target(9),1);
    Exit;
  B1733:
    D.ResultWord(4);
    PC := 1737;
    D.Invoke(D.Target(9),1);
    Exit;
  B1737:
    begin D.Step(1811); goto B1811 end;
  B1739:
    D.ResultWord(139);
    PC := 1744;
    D.Invoke(D.Target(9),1);
    Exit;
  B1744:
    D.ResultWord(118);
    PC := 1749;
    D.Invoke(D.Target(9),1);
    Exit;
  B1749:
    D.ResultWord(4);
    PC := 1753;
    D.Invoke(D.Target(9),1);
    Exit;
  B1753:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1764); goto B1764 end;
  B1764:
    D.ResultWord(54);
    PC := 1769;
    D.Invoke(D.Target(9),1);
    Exit;
  B1769:
    D.ResultWord(139);
    PC := 1774;
    D.Invoke(D.Target(9),1);
    Exit;
  B1774:
    D.ResultWord(116);
    PC := 1779;
    D.Invoke(D.Target(9),1);
    Exit;
  B1779:
    D.ResultWord(4);
    PC := 1783;
    D.Invoke(D.Target(9),1);
    Exit;
  B1783:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1792); goto B1792 end;
  B1792:
    D.ResultWord(54);
    PC := 1797;
    D.Invoke(D.Target(9),1);
    Exit;
  B1797:
    D.ResultWord(255);
    PC := 1802;
    D.Invoke(D.Target(9),1);
    Exit;
  B1802:
    D.ResultWord(116);
    PC := 1807;
    D.Invoke(D.Target(9),1);
    Exit;
  B1807:
    D.ResultWord(4);
    PC := 1811;
    D.Invoke(D.Target(9),1);
    Exit;
  B1811:
    PC := 1814;
    D.Invoke(D.Target(8),1);
    Exit;
  B1814:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.ExternalWord(D.Target(8),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    v6 := D.ExternalWord(D.Target(8),2);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    PC := 1835;
    D.Invoke(D.Target(8),3);
    Exit;
  B1835:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1836, B1859, B1865, B1876, B1900, B1902, B1905, B1912, B1915, B1921, B1930, B1932, B1939, B1946, B1954, B1960, B1962, B1972, B1977, B1979, B1981, B1987, B1995, B1998, B2006, B2009, B2014, B2024, B2026, B2036, B2038, B2044, B2050, B2055, B2061, B2063, B2067, B2073, B2084, B2104, B2106, B2114, B2122, B2128, B2131, B2136, B2139, B2150, B2174, B2176;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1836: goto B1836;
      1859: goto B1859;
      1865: goto B1865;
      1876: goto B1876;
      1900: goto B1900;
      1902: goto B1902;
      1905: goto B1905;
      1912: goto B1912;
      1915: goto B1915;
      1921: goto B1921;
      1930: goto B1930;
      1932: goto B1932;
      1939: goto B1939;
      1946: goto B1946;
      1954: goto B1954;
      1960: goto B1960;
      1962: goto B1962;
      1972: goto B1972;
      1977: goto B1977;
      1979: goto B1979;
      1981: goto B1981;
      1987: goto B1987;
      1995: goto B1995;
      1998: goto B1998;
      2006: goto B2006;
      2009: goto B2009;
      2014: goto B2014;
      2024: goto B2024;
      2026: goto B2026;
      2036: goto B2036;
      2038: goto B2038;
      2044: goto B2044;
      2050: goto B2050;
      2055: goto B2055;
      2061: goto B2061;
      2063: goto B2063;
      2067: goto B2067;
      2073: goto B2073;
      2084: goto B2084;
      2104: goto B2104;
      2106: goto B2106;
      2114: goto B2114;
      2122: goto B2122;
      2128: goto B2128;
      2131: goto B2131;
      2136: goto B2136;
      2139: goto B2139;
      2150: goto B2150;
      2174: goto B2174;
      2176: goto B2176;
    else D.Trap('invalid continuation') end;
  B1836:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.ExternalWord(D.Target(12),2);
    v6 := Ord(v5 > 0);
    D.Words[D.Check(D.Frame^+9)] := v6;
    if v6=0 then begin D.Step(1902); goto B1902 end else begin D.Step(1859); goto B1859 end;
  B1859:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(94);
    PC := 1865;
    D.Invoke(D.Target(14),2);
    Exit;
  B1865:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1876;
    D.Invoke(D.Target(11),3);
    Exit;
  B1876:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(48);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+0)] := 155;
    D.Words[D.Check(Int64(v5)+1)] := 221;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1900;
    D.Invoke(D.Target(11),4);
    Exit;
  B1900:
    D.Release(3);
    begin D.Step(1902); goto B1902 end;
  B1902:
    PC := 1905;
    D.Invoke(D.Target(11),13);
    Exit;
  B1905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 74);
    if v3=0 then begin D.Step(1915); goto B1915 end else begin D.Step(1912); goto B1912 end;
  B1912:
    D.Trap('TRAP 72');
    Exit;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1932); goto B1932 end else begin D.Step(1921); goto B1921 end;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+28;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1930;
    D.Enter(2,D.Frame^);
    Exit;
  B1930:
    begin D.Step(2106); goto B2106 end;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 3);
    if v4=0 then begin D.Step(2038); goto B2038 end else begin D.Step(1939); goto B1939 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(2038); goto B2038 end else begin D.Step(1946); goto B1946 end;
  B1946:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1960); goto B1960 end end else begin D.Step(1954); goto B1954 end;
  B1954:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 5);
    D.ResultWord(v5);
    begin D.Step(1960); goto B1960 end;
  B1960:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2038); goto B2038 end else begin D.Step(1962); goto B1962 end;
  B1962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1981); goto B1981 end else begin D.Step(1972); goto B1972 end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1977;
    D.Enter(14,D.Frame^);
    Exit;
  B1977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1979;
    D.Enter(15,D.Frame^);
    Exit;
  B1979:
    begin D.Step(2106); goto B2106 end;
  B1981:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(2026); goto B2026 end else begin D.Step(1987); goto B1987 end;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 71);
    if v4=0 then begin D.Step(1998); goto B1998 end else begin D.Step(1995); goto B1995 end;
  B1995:
    D.Trap('TRAP 72');
    Exit;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 2);
    if v5=0 then begin D.Step(2009); goto B2009 end else begin D.Step(2006); goto B2006 end;
  B2006:
    D.Trap('TRAP 72');
    Exit;
  B2009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2014;
    D.Enter(14,D.Frame^);
    Exit;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v3)+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2024;
    D.Invoke(D.Target(15),1);
    Exit;
  B2024:
    begin D.Step(2106); goto B2106 end;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+31;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2036;
    D.Enter(2,D.Frame^);
    Exit;
  B2036:
    begin D.Step(2106); goto B2106 end;
  B2038:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2044;
    D.Invoke(D.Target(13),2);
    Exit;
  B2044:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(2063); goto B2063 end else begin D.Step(2050); goto B2050 end;
  B2050:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2055;
    D.Invoke(D.Target(14),2);
    Exit;
  B2055:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2061;
    D.Invoke(D.Target(11),20);
    Exit;
  B2061:
    begin D.Step(2067); goto B2067 end;
  B2063:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(2067); goto B2067 end;
  B2067:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2073;
    D.Enter(14,D.Frame^);
    Exit;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2084;
    D.Invoke(D.Target(11),3);
    Exit;
  B2084:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(24);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+0)] := 255;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2104;
    D.Invoke(D.Target(11),4);
    Exit;
  B2104:
    D.Release(2);
    begin D.Step(2106); goto B2106 end;
  B2106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(2136); goto B2136 end else begin D.Step(2114); goto B2114 end;
  B2114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2122;
    D.Invoke(D.Target(14),10);
    Exit;
  B2122:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2131); goto B2131 end else begin D.Step(2128); goto B2128 end;
  B2128:
    D.Trap('TRAP 72');
    Exit;
  B2131:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 2136;
    D.Invoke(D.Target(11),16);
    Exit;
  B2136:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(2176); goto B2176 end else begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+11);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2150;
    D.Invoke(D.Target(11),3);
    Exit;
  B2150:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(32);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+0)] := 155;
    D.Words[D.Check(Int64(v5)+1)] := 221;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 2174;
    D.Invoke(D.Target(11),4);
    Exit;
  B2174:
    D.Release(3);
    begin D.Step(2176); goto B2176 end;
  B2176:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2177, B2191, B2195, B2199, B2207, B2211, B2214, B2219, B2221, B2226, B2235, B2238, B2243, B2245, B2250, B2259;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2177: goto B2177;
      2191: goto B2191;
      2195: goto B2195;
      2199: goto B2199;
      2207: goto B2207;
      2211: goto B2211;
      2214: goto B2214;
      2219: goto B2219;
      2221: goto B2221;
      2226: goto B2226;
      2235: goto B2235;
      2238: goto B2238;
      2243: goto B2243;
      2245: goto B2245;
      2250: goto B2250;
      2259: goto B2259;
    else D.Trap('invalid continuation') end;
  B2177:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 2191;
    D.Invoke(D.Target(8),1);
    Exit;
  B2191:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 2195;
    D.Invoke(D.Target(8),1);
    Exit;
  B2195:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 2199;
    D.Invoke(D.Target(8),1);
    Exit;
  B2199:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2207;
    D.Invoke(D.Target(13),1);
    Exit;
  B2207:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2211;
    D.Invoke(D.Target(8),3);
    Exit;
  B2211:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2214); goto B2214 end;
  B2214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2226); goto B2226 end else begin D.Step(2219); goto B2219 end;
  B2219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2221;
    D.Enter(4,D.Frame^);
    Exit;
  B2221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2214); goto B2214 end;
  B2226:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 2235;
    D.Invoke(D.Target(8),3);
    Exit;
  B2235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2238); goto B2238 end;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2250); goto B2250 end else begin D.Step(2243); goto B2243 end;
  B2243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2245;
    D.Enter(4,D.Frame^);
    Exit;
  B2245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2238); goto B2238 end;
  B2250:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 2259;
    D.Invoke(D.Target(8),3);
    Exit;
  B2259:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2260, B2295, B2301, B2306, B2315, B2322, B2331, B2337, B2347, B2354, B2361, B2369, B2374, B2381, B2385, B2392, B2396, B2406, B2411, B2416, B2422, B2428, B2432, B2450, B2464, B2469, B2475, B2481, B2491, B2493, B2500, B2505, B2511, B2517, B2523, B2529, B2536, B2537, B2544, B2545, B2548, B2558, B2563, B2569, B2575, B2580, B2583, B2585, B2591, B2596, B2599, B2611, B2623, B2630, B2635, B2642, B2645, B2650, B2652, B2657, B2666, B2675;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2260: goto B2260;
      2295: goto B2295;
      2301: goto B2301;
      2306: goto B2306;
      2315: goto B2315;
      2322: goto B2322;
      2331: goto B2331;
      2337: goto B2337;
      2347: goto B2347;
      2354: goto B2354;
      2361: goto B2361;
      2369: goto B2369;
      2374: goto B2374;
      2381: goto B2381;
      2385: goto B2385;
      2392: goto B2392;
      2396: goto B2396;
      2406: goto B2406;
      2411: goto B2411;
      2416: goto B2416;
      2422: goto B2422;
      2428: goto B2428;
      2432: goto B2432;
      2450: goto B2450;
      2464: goto B2464;
      2469: goto B2469;
      2475: goto B2475;
      2481: goto B2481;
      2491: goto B2491;
      2493: goto B2493;
      2500: goto B2500;
      2505: goto B2505;
      2511: goto B2511;
      2517: goto B2517;
      2523: goto B2523;
      2529: goto B2529;
      2536: goto B2536;
      2537: goto B2537;
      2544: goto B2544;
      2545: goto B2545;
      2548: goto B2548;
      2558: goto B2558;
      2563: goto B2563;
      2569: goto B2569;
      2575: goto B2575;
      2580: goto B2580;
      2583: goto B2583;
      2585: goto B2585;
      2591: goto B2591;
      2596: goto B2596;
      2599: goto B2599;
      2611: goto B2611;
      2623: goto B2623;
      2630: goto B2630;
      2635: goto B2635;
      2642: goto B2642;
      2645: goto B2645;
      2650: goto B2650;
      2652: goto B2652;
      2657: goto B2657;
      2666: goto B2666;
      2675: goto B2675;
    else D.Trap('invalid continuation') end;
  B2260:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.ResultWord(v11);
    PC := 2295;
    D.Invoke(D.Target(10),14);
    Exit;
  B2295:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(2315); goto B2315 end else begin D.Step(2301); goto B2301 end;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(2315); goto B2315 end else begin D.Step(2306); goto B2306 end;
  B2306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2315;
    D.Enter(2,D.Frame^);
    Exit;
  B2315:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 2322;
    D.Invoke(D.Target(13),3);
    Exit;
  B2322:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2331;
    D.Invoke(D.Target(14),18);
    Exit;
  B2331:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2347); goto B2347 end else begin D.Step(2337); goto B2337 end;
  B2337:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2347;
    D.Enter(2,D.Frame^);
    Exit;
  B2347:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2354;
    D.Invoke(D.Target(13),2);
    Exit;
  B2354:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2361;
    D.Invoke(D.Target(11),20);
    Exit;
  B2361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    begin D.Step(2369); goto B2369 end;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2411); goto B2411 end else begin D.Step(2374); goto B2374 end;
  B2374:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 79);
    if v3=0 then begin D.Step(2385); goto B2385 end else begin D.Step(2381); goto B2381 end;
  B2381:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(2406); goto B2406 end;
  B2385:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 52);
    if v3=0 then begin D.Step(2396); goto B2396 end else begin D.Step(2392); goto B2392 end;
  B2392:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2406); goto B2406 end;
  B2396:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2406;
    D.Enter(2,D.Frame^);
    Exit;
  B2406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2369); goto B2369 end;
  B2411:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2464); goto B2464 end else begin D.Step(2416); goto B2416 end;
  B2416:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2422;
    D.Invoke(D.Target(13),2);
    Exit;
  B2422:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2464); goto B2464 end else begin D.Step(2428); goto B2428 end;
  B2428:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2432;
    D.Enter(6,D.Frame^);
    Exit;
  B2432:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2450;
    D.Invoke(D.Target(11),20);
    Exit;
  B2450:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.ExternalWord(D.Target(10),9);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.ForwardWords(v1,v6,4);
    begin D.Step(2464); goto B2464 end;
  B2464:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2493); goto B2493 end else begin D.Step(2469); goto B2469 end;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2475;
    D.Invoke(D.Target(13),2);
    Exit;
  B2475:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2500); goto B2500 end else begin D.Step(2481); goto B2481 end;
  B2481:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2491;
    D.Enter(2,D.Frame^);
    Exit;
  B2491:
    begin D.Step(2500); goto B2500 end;
  B2493:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(6)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    begin D.Step(2500); goto B2500 end;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2545); goto B2545 end else begin D.Step(2505); goto B2505 end;
  B2505:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2545); goto B2545 end else begin D.Step(2511); goto B2511 end;
  B2511:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2545); goto B2545 end else begin D.Step(2517); goto B2517 end;
  B2517:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2545); goto B2545 end else begin D.Step(2523); goto B2523 end;
  B2523:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2537); goto B2537 end else begin D.Step(2529); goto B2529 end;
  B2529:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(2545); goto B2545 end else begin D.Step(2536); goto B2536 end;
  B2536:
    D.ReturnFrame();
    Exit;
  B2537:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(2545); goto B2545 end else begin D.Step(2544); goto B2544 end;
  B2544:
    D.ReturnFrame();
    Exit;
  B2545:
    PC := 2548;
    D.Invoke(D.Target(8),1);
    Exit;
  B2548:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2558;
    D.Invoke(D.Target(8),3);
    Exit;
  B2558:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2642); goto B2642 end else begin D.Step(2563); goto B2563 end;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2585); goto B2585 end else begin D.Step(2569); goto B2569 end;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2575;
    D.Invoke(D.Target(11),18);
    Exit;
  B2575:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2580;
    D.Invoke(D.Target(11),6);
    Exit;
  B2580:
    PC := 2583;
    D.Invoke(D.Target(11),11);
    Exit;
  B2583:
    begin D.Step(2599); goto B2599 end;
  B2585:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2591;
    D.Invoke(D.Target(11),18);
    Exit;
  B2591:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2596;
    D.Invoke(D.Target(11),6);
    Exit;
  B2596:
    PC := 2599;
    D.Invoke(D.Target(11),11);
    Exit;
  B2599:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+2)] := 2;
    v2 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2611;
    D.Invoke(D.Target(8),1);
    Exit;
  B2611:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(8),2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v6 = 1);
    if v7=0 then begin D.Step(2630); goto B2630 end else begin D.Step(2623); goto B2623 end;
  B2623:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+3)] := 3;
    begin D.Step(2635); goto B2635 end;
  B2630:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+3)] := 13;
    begin D.Step(2635); goto B2635 end;
  B2635:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 2642;
    D.Invoke(D.Target(8),3);
    Exit;
  B2642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2645); goto B2645 end;
  B2645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2657); goto B2657 end else begin D.Step(2650); goto B2650 end;
  B2650:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2652;
    D.Enter(4,D.Frame^);
    Exit;
  B2652:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(2645); goto B2645 end;
  B2657:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2666;
    D.Invoke(D.Target(11),8);
    Exit;
  B2666:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 2675;
    D.Invoke(D.Target(8),3);
    Exit;
  B2675:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2676, B2690, B2700, B2708, B2712, B2714, B2717, B2721, B2731, B2738, B2742, B2745, B2750, B2752, B2757, B2766, B2768, B2774, B2777, B2787, B2790, B2795, B2797, B2802, B2809, B2813, B2815, B2818, B2828, B2831, B2836, B2838, B2843, B2852;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2676: goto B2676;
      2690: goto B2690;
      2700: goto B2700;
      2708: goto B2708;
      2712: goto B2712;
      2714: goto B2714;
      2717: goto B2717;
      2721: goto B2721;
      2731: goto B2731;
      2738: goto B2738;
      2742: goto B2742;
      2745: goto B2745;
      2750: goto B2750;
      2752: goto B2752;
      2757: goto B2757;
      2766: goto B2766;
      2768: goto B2768;
      2774: goto B2774;
      2777: goto B2777;
      2787: goto B2787;
      2790: goto B2790;
      2795: goto B2795;
      2797: goto B2797;
      2802: goto B2802;
      2809: goto B2809;
      2813: goto B2813;
      2815: goto B2815;
      2818: goto B2818;
      2828: goto B2828;
      2831: goto B2831;
      2836: goto B2836;
      2838: goto B2838;
      2843: goto B2843;
      2852: goto B2852;
    else D.Trap('invalid continuation') end;
  B2676:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 2690;
    D.Invoke(D.Target(8),1);
    Exit;
  B2690:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(2768); goto B2768 end else begin D.Step(2700); goto B2700 end;
  B2700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 73);
    if v4=0 then begin D.Step(2714); goto B2714 end else begin D.Step(2708); goto B2708 end;
  B2708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2712;
    D.Enter(18,D.Frame^);
    Exit;
  B2712:
    begin D.Step(2852); goto B2852 end;
  B2714:
    PC := 2717;
    D.Invoke(D.Target(8),1);
    Exit;
  B2717:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 2721;
    D.Invoke(D.Target(8),1);
    Exit;
  B2721:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2731;
    D.Invoke(D.Target(8),3);
    Exit;
  B2731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2738;
    D.Invoke(D.Target(13),1);
    Exit;
  B2738:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2742;
    D.Invoke(D.Target(8),3);
    Exit;
  B2742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2745); goto B2745 end;
  B2745:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2757); goto B2757 end else begin D.Step(2750); goto B2750 end;
  B2750:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2752;
    D.Enter(4,D.Frame^);
    Exit;
  B2752:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2745); goto B2745 end;
  B2757:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 2766;
    D.Invoke(D.Target(8),3);
    Exit;
  B2766:
    begin D.Step(2852); goto B2852 end;
  B2768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2815); goto B2815 end else begin D.Step(2774); goto B2774 end;
  B2774:
    PC := 2777;
    D.Invoke(D.Target(8),1);
    Exit;
  B2777:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2787;
    D.Invoke(D.Target(8),3);
    Exit;
  B2787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2790); goto B2790 end;
  B2790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2802); goto B2802 end else begin D.Step(2795); goto B2795 end;
  B2795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2797;
    D.Enter(4,D.Frame^);
    Exit;
  B2797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2790); goto B2790 end;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2809;
    D.Invoke(D.Target(13),1);
    Exit;
  B2809:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2813;
    D.Invoke(D.Target(8),3);
    Exit;
  B2813:
    begin D.Step(2852); goto B2852 end;
  B2815:
    PC := 2818;
    D.Invoke(D.Target(8),1);
    Exit;
  B2818:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2828;
    D.Invoke(D.Target(8),3);
    Exit;
  B2828:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2831); goto B2831 end;
  B2831:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2843); goto B2843 end else begin D.Step(2836); goto B2836 end;
  B2836:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2838;
    D.Enter(4,D.Frame^);
    Exit;
  B2838:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2831); goto B2831 end;
  B2843:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 2852;
    D.Invoke(D.Target(8),3);
    Exit;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2856, B2863, B2871, B2875, B2877, B2887, B2897, B2900;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2856: goto B2856;
      2863: goto B2863;
      2871: goto B2871;
      2875: goto B2875;
      2877: goto B2877;
      2887: goto B2887;
      2897: goto B2897;
      2900: goto B2900;
    else D.Trap('invalid continuation') end;
  B2856:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2875); goto B2875 end end else begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 78);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2875); goto B2875 end end else begin D.Step(2871); goto B2871 end;
  B2871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(2875); goto B2875 end;
  B2875:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2887); goto B2887 end else begin D.Step(2877); goto B2877 end;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2887;
    D.Enter(2,D.Frame^);
    Exit;
  B2887:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    PC := 2897;
    D.Invoke(D.Target(8),1);
    Exit;
  B2897:
    PC := 2900;
    D.Invoke(D.Target(8),3);
    Exit;
  B2900:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2901, B2916, B2920, B2930, B2934, B2941, B2946, B2958, B2972, B2978, B2983, B2986, B3002, B3007, B3012, B3014, B3019, B3024, B3038, B3041, B3058, B3072, B3103, B3127, B3143, B3150, B3155, B3165, B3177, B3184, B3189, B3191, B3196, B3206, B3210, B3219, B3222, B3224, B3229, B3231, B3236, B3245;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2901: goto B2901;
      2916: goto B2916;
      2920: goto B2920;
      2930: goto B2930;
      2934: goto B2934;
      2941: goto B2941;
      2946: goto B2946;
      2958: goto B2958;
      2972: goto B2972;
      2978: goto B2978;
      2983: goto B2983;
      2986: goto B2986;
      3002: goto B3002;
      3007: goto B3007;
      3012: goto B3012;
      3014: goto B3014;
      3019: goto B3019;
      3024: goto B3024;
      3038: goto B3038;
      3041: goto B3041;
      3058: goto B3058;
      3072: goto B3072;
      3103: goto B3103;
      3127: goto B3127;
      3143: goto B3143;
      3150: goto B3150;
      3155: goto B3155;
      3165: goto B3165;
      3177: goto B3177;
      3184: goto B3184;
      3189: goto B3189;
      3191: goto B3191;
      3196: goto B3196;
      3206: goto B3206;
      3210: goto B3210;
      3219: goto B3219;
      3222: goto B3222;
      3224: goto B3224;
      3229: goto B3229;
      3231: goto B3231;
      3236: goto B3236;
      3245: goto B3245;
    else D.Trap('invalid continuation') end;
  B2901:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 2916;
    D.Invoke(D.Target(8),1);
    Exit;
  B2916:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2920;
    D.Invoke(D.Target(8),1);
    Exit;
  B2920:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Global(6)];
    D.ResultWord(2);
    D.ResultWord(v5);
    PC := 2930;
    D.Invoke(D.Target(11),6);
    Exit;
  B2930:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(2941); goto B2941 end else begin D.Step(2934); goto B2934 end;
  B2934:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+3)] := 13;
    begin D.Step(2946); goto B2946 end;
  B2941:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+3)] := 3;
    begin D.Step(2946); goto B2946 end;
  B2946:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v3);
    D.SaveValues();
    PC := 2958;
    D.Invoke(D.Target(8),1);
    Exit;
  B2958:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v4)+2)] := 2;
    v5 := D.ExternalWord(D.Target(8),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 2972;
    D.Invoke(D.Target(8),3);
    Exit;
  B2972:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2986); goto B2986 end else begin D.Step(2978); goto B2978 end;
  B2978:
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 2983;
    D.Invoke(D.Target(11),17);
    Exit;
  B2983:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+11)] := 2;
    begin D.Step(2986); goto B2986 end;
  B2986:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3014); goto B3014 end else begin D.Step(3002); goto B3002 end;
  B3002:
    D.ResultWord(137);
    PC := 3007;
    D.Invoke(D.Target(9),1);
    Exit;
  B3007:
    D.ResultWord(198);
    PC := 3012;
    D.Invoke(D.Target(9),1);
    Exit;
  B3012:
    begin D.Step(3024); goto B3024 end;
  B3014:
    D.ResultWord(137);
    PC := 3019;
    D.Invoke(D.Target(9),1);
    Exit;
  B3019:
    D.ResultWord(206);
    PC := 3024;
    D.Invoke(D.Target(9),1);
    Exit;
  B3024:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v7;
    v8 := D.Words[D.Global(6)];
    D.ResultWord(2);
    D.ResultWord(v8);
    PC := 3038;
    D.Invoke(D.Target(11),6);
    Exit;
  B3038:
    PC := 3041;
    D.Invoke(D.Target(11),11);
    Exit;
  B3041:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v1)+3)] := 2;
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.ExternalWord(D.Target(8),2);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 3058;
    D.Invoke(D.Target(8),1);
    Exit;
  B3058:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(Int64(v4)+2)] := 2;
    v5 := D.ExternalWord(D.Target(8),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 3072;
    D.Invoke(D.Target(8),3);
    Exit;
  B3072:
    v1 := D.ExternalWord(D.Target(8),2);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (7));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v13);
    D.ResultWord(4);
    PC := 3103;
    D.Invoke(D.Target(4),10);
    Exit;
  B3103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) - (v8));
    if (v9<0) or (v9>999) then D.Trap('range');
    v10 := LongInt(Int64(v4) + (v9));
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := LongInt(Int64(v12) - (v14));
    v16 := LongInt(Int64(v15) + (1));
    D.ResultWord(v2);
    D.ResultWord(v10);
    D.ResultWord(v16);
    PC := 3127;
    D.Invoke(D.Target(2),1);
    Exit;
  B3127:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 3143;
    D.Invoke(D.Target(4),10);
    Exit;
  B3143:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+9)] := 0;
    begin D.Step(3150); goto B3150 end;
  B3150:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3206); goto B3206 end else begin D.Step(3155); goto B3155 end;
  B3155:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    D.ResultWord(v6);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 3165;
    D.Invoke(D.Target(8),1);
    Exit;
  B3165:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Check(v6);
    if (v8<0) or (v8>D.Words[D.Check(v9+1)]) then D.Trap('dynamic array range');
    v10 := D.Words[v9];
    v11 := D.Words[D.Check(Int64(v10)+(v8))];
    D.ResultWord(v11);
    PC := 3177;
    D.Invoke(D.Target(8),3);
    Exit;
  B3177:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(3184); goto B3184 end;
  B3184:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3196); goto B3196 end else begin D.Step(3189); goto B3189 end;
  B3189:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3191;
    D.Enter(4,D.Frame^);
    Exit;
  B3191:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3184); goto B3184 end;
  B3196:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(3150); goto B3150 end;
  B3206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3210;
    D.Invoke(D.Target(8),3);
    Exit;
  B3210:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3224); goto B3224 end else begin D.Step(3219); goto B3219 end;
  B3219:
    D.ResultWord(69);
    PC := 3222;
    D.Enter(8,D.Frame^);
    Exit;
  B3222:
    begin D.Step(3236); goto B3236 end;
  B3224:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3236); goto B3236 end else begin D.Step(3229); goto B3229 end;
  B3229:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3231;
    D.Enter(4,D.Frame^);
    Exit;
  B3231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3224); goto B3224 end;
  B3236:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 3245;
    D.Invoke(D.Target(8),3);
    Exit;
  B3245:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3246, B3257, B3261, B3263, B3268, B3280, B3285, B3291, B3294, B3301, B3307, B3316, B3321, B3330, B3341, B3346, B3348, B3353;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3246: goto B3246;
      3257: goto B3257;
      3261: goto B3261;
      3263: goto B3263;
      3268: goto B3268;
      3280: goto B3280;
      3285: goto B3285;
      3291: goto B3291;
      3294: goto B3294;
      3301: goto B3301;
      3307: goto B3307;
      3316: goto B3316;
      3321: goto B3321;
      3330: goto B3330;
      3341: goto B3341;
      3346: goto B3346;
      3348: goto B3348;
      3353: goto B3353;
    else D.Trap('invalid continuation') end;
  B3246:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3261); goto B3261 end end else begin D.Step(3257); goto B3257 end;
  B3257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(3261); goto B3261 end;
  B3261:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3268); goto B3268 end else begin D.Step(3263); goto B3263 end;
  B3263:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3280); goto B3280 end;
  B3268:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) - (v5));
    if (v6<0) or (v6>999) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v2)+(v6))];
    D.Words[D.Check(D.Frame^+4)] := v7;
    begin D.Step(3280); goto B3280 end;
  B3280:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(3321); goto B3321 end else begin D.Step(3285); goto B3285 end;
  B3285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(3294); goto B3294 end else begin D.Step(3291); goto B3291 end;
  B3291:
    D.Trap('TRAP 72');
    Exit;
  B3294:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+9)] := 0;
    begin D.Step(3301); goto B3301 end;
  B3301:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(3316); goto B3316 end else begin D.Step(3307); goto B3307 end;
  B3307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (9));
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(3301); goto B3301 end;
  B3316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3341); goto B3341 end;
  B3321:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3341); goto B3341 end else begin D.Step(3330); goto B3330 end;
  B3330:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Pool()+38;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3341;
    D.Enter(2,D.Frame^);
    Exit;
  B3341:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3353); goto B3353 end else begin D.Step(3346); goto B3346 end;
  B3346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3348;
    D.Enter(4,D.Frame^);
    Exit;
  B3348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(3341); goto B3341 end;
  B3353:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3354, B3377, B3385, B3391, B3394, B3397, B3414, B3436, B3446, B3452, B3455, B3456, B3461, B3468, B3471, B3476, B3482, B3488, B3494, B3497, B3510, B3516, B3522, B3525, B3528, B3534, B3540, B3543, B3548, B3550, B3556, B3565, B3571, B3585, B3595, B3611, B3613, B3618, B3623, B3625, B3630, B3635, B3645, B3654, B3664, B3669, B3675, B3681, B3685, B3686, B3691, B3693;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      3354: goto B3354;
      3377: goto B3377;
      3385: goto B3385;
      3391: goto B3391;
      3394: goto B3394;
      3397: goto B3397;
      3414: goto B3414;
      3436: goto B3436;
      3446: goto B3446;
      3452: goto B3452;
      3455: goto B3455;
      3456: goto B3456;
      3461: goto B3461;
      3468: goto B3468;
      3471: goto B3471;
      3476: goto B3476;
      3482: goto B3482;
      3488: goto B3488;
      3494: goto B3494;
      3497: goto B3497;
      3510: goto B3510;
      3516: goto B3516;
      3522: goto B3522;
      3525: goto B3525;
      3528: goto B3528;
      3534: goto B3534;
      3540: goto B3540;
      3543: goto B3543;
      3548: goto B3548;
      3550: goto B3550;
      3556: goto B3556;
      3565: goto B3565;
      3571: goto B3571;
      3585: goto B3585;
      3595: goto B3595;
      3611: goto B3611;
      3613: goto B3613;
      3618: goto B3618;
      3623: goto B3623;
      3625: goto B3625;
      3630: goto B3630;
      3635: goto B3635;
      3645: goto B3645;
      3654: goto B3654;
      3664: goto B3664;
      3669: goto B3669;
      3675: goto B3675;
      3681: goto B3681;
      3685: goto B3685;
      3686: goto B3686;
      3691: goto B3691;
      3693: goto B3693;
    else D.Trap('invalid continuation') end;
  B3354:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1000);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 3377;
    D.Invoke(D.Target(10),13);
    Exit;
  B3377:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3385;
    D.Invoke(D.Target(14),10);
    Exit;
  B3385:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3394); goto B3394 end else begin D.Step(3391); goto B3391 end;
  B3391:
    D.Trap('TRAP 72');
    Exit;
  B3394:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(3397); goto B3397 end;
  B3397:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 999;
    begin D.Step(3414); goto B3414 end;
  B3414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    if (v2<0) or (v2>999) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(3414); goto B3414 end else begin D.Step(3436); goto B3436 end;
  B3436:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3456); goto B3456 end else begin D.Step(3446); goto B3446 end;
  B3446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3452;
    D.Invoke(D.Target(13),2);
    Exit;
  B3452:
    D.ResultWord(0);
    PC := 3455;
    D.Enter(23,D.Frame^);
    Exit;
  B3455:
    D.ReturnFrame();
    Exit;
  B3456:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3630); goto B3630 end else begin D.Step(3461); goto B3461 end;
  B3461:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 75);
    if v3=0 then begin D.Step(3623); goto B3623 end else begin D.Step(3468); goto B3468 end;
  B3468:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(3471); goto B3471 end;
  B3471:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3618); goto B3618 end else begin D.Step(3476); goto B3476 end;
  B3476:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 11);
    if v3=0 then begin D.Step(3611); goto B3611 end else begin D.Step(3482); goto B3482 end;
  B3482:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3488;
    D.Invoke(D.Target(13),2);
    Exit;
  B3488:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3497); goto B3497 end else begin D.Step(3494); goto B3494 end;
  B3494:
    D.Trap('TRAP 72');
    Exit;
  B3497:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.Step(3528); goto B3528 end else begin D.Step(3510); goto B3510 end;
  B3510:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3516;
    D.Invoke(D.Target(13),2);
    Exit;
  B3516:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3525); goto B3525 end else begin D.Step(3522); goto B3522 end;
  B3522:
    D.Trap('TRAP 72');
    Exit;
  B3525:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    begin D.Step(3528); goto B3528 end;
  B3528:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3613); goto B3613 end else begin D.Step(3534); goto B3534 end;
  B3534:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3543); goto B3543 end else begin D.Step(3540); goto B3540 end;
  B3540:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3543); goto B3543 end;
  B3543:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3550); goto B3550 end else begin D.Step(3548); goto B3548 end;
  B3548:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(3550); goto B3550 end;
  B3550:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3613); goto B3613 end else begin D.Step(3556); goto B3556 end;
  B3556:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (999));
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3613); goto B3613 end else begin D.Step(3565); goto B3565 end;
  B3565:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3613); goto B3613 end else begin D.Step(3571); goto B3571 end;
  B3571:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    if (v4<0) or (v4>999) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(3595); goto B3595 end else begin D.Step(3585); goto B3585 end;
  B3585:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Pool()+43;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3595;
    D.Enter(2,D.Frame^);
    Exit;
  B3595:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    if (v4<0) or (v4>999) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v4))] := v5;
    v6 := D.Check(D.Frame^+16);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(3565); goto B3565 end;
  B3611:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 3613;
    D.Enter(4,D.Frame^);
    Exit;
  B3613:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(3471); goto B3471 end;
  B3618:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3625); goto B3625 end;
  B3623:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 3625;
    D.Enter(4,D.Frame^);
    Exit;
  B3625:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(3456); goto B3456 end;
  B3630:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3645); goto B3645 end else begin D.Step(3635); goto B3635 end;
  B3635:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (999));
    v4 := Ord(v1 <= v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(3669); goto B3669 end else begin D.Step(3645); goto B3645 end;
  B3645:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 > 999);
    if v4=0 then begin D.Step(3664); goto B3664 end else begin D.Step(3654); goto B3654 end;
  B3654:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+48;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3664;
    D.Enter(2,D.Frame^);
    Exit;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3397); goto B3397 end;
  B3669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3675;
    D.Invoke(D.Target(13),2);
    Exit;
  B3675:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3686); goto B3686 end else begin D.Step(3681); goto B3681 end;
  B3681:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3685;
    D.Enter(23,D.Frame^);
    Exit;
  B3685:
    D.ReturnFrame();
    Exit;
  B3686:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3691;
    D.Invoke(D.Target(11),18);
    Exit;
  B3691:
    PC := 3693;
    D.Enter(22,D.Frame^);
    Exit;
  B3693:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3694, B3708, B3724, B3743, B3746, B3751, B3756, B3757, B3762, B3767, B3768, B3773, B3778, B3783, B3788, B3789, B3790, B3793, B3794, B3813, B3816, B3821, B3826, B3827, B3832, B3837, B3838, B3843, B3848, B3853, B3858, B3859, B3860, B3863;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3694: goto B3694;
      3708: goto B3708;
      3724: goto B3724;
      3743: goto B3743;
      3746: goto B3746;
      3751: goto B3751;
      3756: goto B3756;
      3757: goto B3757;
      3762: goto B3762;
      3767: goto B3767;
      3768: goto B3768;
      3773: goto B3773;
      3778: goto B3778;
      3783: goto B3783;
      3788: goto B3788;
      3789: goto B3789;
      3790: goto B3790;
      3793: goto B3793;
      3794: goto B3794;
      3813: goto B3813;
      3816: goto B3816;
      3821: goto B3821;
      3826: goto B3826;
      3827: goto B3827;
      3832: goto B3832;
      3837: goto B3837;
      3838: goto B3838;
      3843: goto B3843;
      3848: goto B3848;
      3853: goto B3853;
      3858: goto B3858;
      3859: goto B3859;
      3860: goto B3860;
      3863: goto B3863;
    else D.Trap('invalid continuation') end;
  B3694:
    D.Reserve(2);
    v1 := D.Pool()+54;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+58;
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(1);
    PC := 3708;
    D.Invoke(D.Target(11),1);
    Exit;
  B3708:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3794); goto B3794 end else begin D.Step(3724); goto B3724 end;
  B3724:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(3789); goto B3789 end else begin D.Step(3743); goto B3743 end;
  B3743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3746:
    D.ResultWord(246);
    PC := 3751;
    D.Invoke(D.Target(9),1);
    Exit;
  B3751:
    D.ResultWord(208);
    PC := 3756;
    D.Invoke(D.Target(9),1);
    Exit;
  B3756:
    D.ReturnFrame();
    Exit;
  B3757:
    D.ResultWord(247);
    PC := 3762;
    D.Invoke(D.Target(9),1);
    Exit;
  B3762:
    D.ResultWord(208);
    PC := 3767;
    D.Invoke(D.Target(9),1);
    Exit;
  B3767:
    D.ReturnFrame();
    Exit;
  B3768:
    D.ResultWord(247);
    PC := 3773;
    D.Invoke(D.Target(9),1);
    Exit;
  B3773:
    D.ResultWord(208);
    PC := 3778;
    D.Invoke(D.Target(9),1);
    Exit;
  B3778:
    D.ResultWord(247);
    PC := 3783;
    D.Invoke(D.Target(9),1);
    Exit;
  B3783:
    D.ResultWord(210);
    PC := 3788;
    D.Invoke(D.Target(9),1);
    Exit;
  B3788:
    D.ReturnFrame();
    Exit;
  B3789:
    v1 := D.Argument();
    begin D.Step(3790); goto B3790 end;
  B3790:
    D.Trap('TRAP 69');
    Exit;
  B3793:
    D.ReturnFrame();
    Exit;
  B3794:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(3859); goto B3859 end else begin D.Step(3813); goto B3813 end;
  B3813:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3816:
    D.ResultWord(246);
    PC := 3821;
    D.Invoke(D.Target(9),1);
    Exit;
  B3821:
    D.ResultWord(209);
    PC := 3826;
    D.Invoke(D.Target(9),1);
    Exit;
  B3826:
    D.ReturnFrame();
    Exit;
  B3827:
    D.ResultWord(247);
    PC := 3832;
    D.Invoke(D.Target(9),1);
    Exit;
  B3832:
    D.ResultWord(209);
    PC := 3837;
    D.Invoke(D.Target(9),1);
    Exit;
  B3837:
    D.ReturnFrame();
    Exit;
  B3838:
    D.ResultWord(247);
    PC := 3843;
    D.Invoke(D.Target(9),1);
    Exit;
  B3843:
    D.ResultWord(209);
    PC := 3848;
    D.Invoke(D.Target(9),1);
    Exit;
  B3848:
    D.ResultWord(247);
    PC := 3853;
    D.Invoke(D.Target(9),1);
    Exit;
  B3853:
    D.ResultWord(211);
    PC := 3858;
    D.Invoke(D.Target(9),1);
    Exit;
  B3858:
    D.ReturnFrame();
    Exit;
  B3859:
    v1 := D.Argument();
    begin D.Step(3860); goto B3860 end;
  B3860:
    D.Trap('TRAP 69');
    Exit;
  B3863:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3864, B3886, B3897, B3903, B3913, B3920, B3922, B3928, B3932, B3948, B3953, B3961, B3968, B3973, B3975, B3986, B3988, B3998, B4004, B4010, B4014, B4016, B4020, B4025, B4029, B4032, B4040, B4052, B4053, B4055, B4060, B4063, B4064, B4072, B4080, B4081, B4086, B4089;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3864: goto B3864;
      3886: goto B3886;
      3897: goto B3897;
      3903: goto B3903;
      3913: goto B3913;
      3920: goto B3920;
      3922: goto B3922;
      3928: goto B3928;
      3932: goto B3932;
      3948: goto B3948;
      3953: goto B3953;
      3961: goto B3961;
      3968: goto B3968;
      3973: goto B3973;
      3975: goto B3975;
      3986: goto B3986;
      3988: goto B3988;
      3998: goto B3998;
      4004: goto B4004;
      4010: goto B4010;
      4014: goto B4014;
      4016: goto B4016;
      4020: goto B4020;
      4025: goto B4025;
      4029: goto B4029;
      4032: goto B4032;
      4040: goto B4040;
      4052: goto B4052;
      4053: goto B4053;
      4055: goto B4055;
      4060: goto B4060;
      4063: goto B4063;
      4064: goto B4064;
      4072: goto B4072;
      4080: goto B4080;
      4081: goto B4081;
      4086: goto B4086;
      4089: goto B4089;
    else D.Trap('invalid continuation') end;
  B3864:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := Ord(v8 <> 15);
    if v9=0 then begin D.Step(3897); goto B3897 end else begin D.Step(3886); goto B3886 end;
  B3886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3897;
    D.Enter(2,D.Frame^);
    Exit;
  B3897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3903;
    D.Invoke(D.Target(14),19);
    Exit;
  B3903:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 31);
    D.Words[D.Check(D.Frame^+10)] := v4;
    if v4=0 then begin D.Step(3922); goto B3922 end else begin D.Step(3913); goto B3913 end;
  B3913:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3920;
    D.Invoke(D.Target(13),2);
    Exit;
  B3920:
    begin D.Step(3928); goto B3928 end;
  B3922:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3928;
    D.Invoke(D.Target(13),2);
    Exit;
  B3928:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 3932;
    D.Invoke(D.Target(13),3);
    Exit;
  B3932:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(10),17);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),18);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3948;
    D.Enter(3,D.Frame^);
    Exit;
  B3948:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3953;
    D.Enter(3,D.Frame^);
    Exit;
  B3953:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(3998); goto B3998 end else begin D.Step(3961); goto B3961 end;
  B3961:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3973); goto B3973 end end else begin D.Step(3968); goto B3968 end;
  B3968:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(3973); goto B3973 end;
  B3973:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3988); goto B3988 end else begin D.Step(3975); goto B3975 end;
  B3975:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+11;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3986;
    D.Enter(2,D.Frame^);
    Exit;
  B3986:
    begin D.Step(4029); goto B4029 end;
  B3988:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    if Cardinal(v5)>31 then D.Trap('set element');
    v6 := LongInt(Cardinal(1) shl v5);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(4029); goto B4029 end;
  B3998:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4004;
    D.Invoke(D.Target(11),18);
    Exit;
  B4004:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=0 then begin D.Step(4016); goto B4016 end else begin D.Step(4010); goto B4010 end;
  B4010:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 4014;
    D.Invoke(D.Target(14),16);
    Exit;
  B4014:
    begin D.Step(4025); goto B4025 end;
  B4016:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    if v2=0 then begin D.Step(4025); goto B4025 end else begin D.Step(4020); goto B4020 end;
  B4020:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4025;
    D.Invoke(D.Target(11),6);
    Exit;
  B4025:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4029;
    D.Invoke(D.Target(14),17);
    Exit;
  B4029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4064); goto B4064 end else begin D.Step(4032); goto B4032 end;
  B4032:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4053); goto B4053 end else begin D.Step(4040); goto B4040 end;
  B4040:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := -(1);
    v5 := v4 and not (v3);
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4052;
    D.Invoke(D.Target(11),8);
    Exit;
  B4052:
    D.ReturnFrame();
    Exit;
  B4053:
    PC := 4055;
    D.Enter(24,D.Frame^);
    Exit;
  B4055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 4060;
    D.Invoke(D.Target(11),7);
    Exit;
  B4060:
    PC := 4063;
    D.Invoke(D.Target(11),11);
    Exit;
  B4063:
    D.ReturnFrame();
    Exit;
  B4064:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4081); goto B4081 end else begin D.Step(4072); goto B4072 end;
  B4072:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4080;
    D.Invoke(D.Target(11),8);
    Exit;
  B4080:
    D.ReturnFrame();
    Exit;
  B4081:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 4086;
    D.Invoke(D.Target(11),7);
    Exit;
  B4086:
    PC := 4089;
    D.Invoke(D.Target(11),11);
    Exit;
  B4089:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B4090, B4113, B4118, B4121, B4127, B4134, B4138, B4144, B4152, B4158, B4164, B4167, B4176, B4177, B4186, B4187, B4193, B4196, B4201, B4203, B4208, B4211, B4212, B4218, B4224, B4227, B4232, B4238, B4246, B4252, B4255, B4259, B4261, B4265, B4269, B4270, B4271, B4281;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4090: goto B4090;
      4113: goto B4113;
      4118: goto B4118;
      4121: goto B4121;
      4127: goto B4127;
      4134: goto B4134;
      4138: goto B4138;
      4144: goto B4144;
      4152: goto B4152;
      4158: goto B4158;
      4164: goto B4164;
      4167: goto B4167;
      4176: goto B4176;
      4177: goto B4177;
      4186: goto B4186;
      4187: goto B4187;
      4193: goto B4193;
      4196: goto B4196;
      4201: goto B4201;
      4203: goto B4203;
      4208: goto B4208;
      4211: goto B4211;
      4212: goto B4212;
      4218: goto B4218;
      4224: goto B4224;
      4227: goto B4227;
      4232: goto B4232;
      4238: goto B4238;
      4246: goto B4246;
      4252: goto B4252;
      4255: goto B4255;
      4259: goto B4259;
      4261: goto B4261;
      4265: goto B4265;
      4269: goto B4269;
      4270: goto B4270;
      4271: goto B4271;
      4281: goto B4281;
    else D.Trap('invalid continuation') end;
  B4090:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+62;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.ResultWord(v9);
    PC := 4113;
    D.Invoke(D.Target(10),14);
    Exit;
  B4113:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4270); goto B4270 end else begin D.Step(4118); goto B4118 end;
  B4118:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4127;
    D.Invoke(D.Target(14),19);
    Exit;
  B4127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4134;
    D.Invoke(D.Target(14),10);
    Exit;
  B4134:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4138;
    D.Enter(3,D.Frame^);
    Exit;
  B4138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4152); goto B4152 end else begin D.Step(4144); goto B4144 end;
  B4144:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    begin D.Step(4158); goto B4158 end;
  B4152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4158;
    D.Invoke(D.Target(13),2);
    Exit;
  B4158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(4187); goto B4187 end else begin D.Step(4164); goto B4164 end;
  B4164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4177); goto B4177 end else begin D.Step(4167); goto B4167 end;
  B4167:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4176;
    D.Invoke(D.Target(11),8);
    Exit;
  B4176:
    D.ReturnFrame();
    Exit;
  B4177:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4186;
    D.Invoke(D.Target(11),8);
    Exit;
  B4186:
    D.ReturnFrame();
    Exit;
  B4187:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4193;
    D.Invoke(D.Target(11),18);
    Exit;
  B4193:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4203); goto B4203 end else begin D.Step(4196); goto B4196 end;
  B4196:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4201;
    D.Invoke(D.Target(11),7);
    Exit;
  B4201:
    begin D.Step(4208); goto B4208 end;
  B4203:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 4208;
    D.Invoke(D.Target(11),7);
    Exit;
  B4208:
    PC := 4211;
    D.Invoke(D.Target(11),11);
    Exit;
  B4211:
    D.ReturnFrame();
    Exit;
  B4212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4218;
    D.Invoke(D.Target(14),19);
    Exit;
  B4218:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(4227); goto B4227 end else begin D.Step(4224); goto B4224 end;
  B4224:
    PC := 4227;
    D.Invoke(D.Target(11),12);
    Exit;
  B4227:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4232;
    D.Invoke(D.Target(11),18);
    Exit;
  B4232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4246); goto B4246 end else begin D.Step(4238); goto B4238 end;
  B4238:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    begin D.Step(4252); goto B4252 end;
  B4246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4252;
    D.Invoke(D.Target(13),2);
    Exit;
  B4252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4261); goto B4261 end else begin D.Step(4255); goto B4255 end;
  B4255:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4259;
    D.Invoke(D.Target(11),23);
    Exit;
  B4259:
    begin D.Step(4265); goto B4265 end;
  B4261:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4265;
    D.Invoke(D.Target(11),22);
    Exit;
  B4265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4269;
    D.Invoke(D.Target(11),19);
    Exit;
  B4269:
    D.ReturnFrame();
    Exit;
  B4270:
    v1 := D.Argument();
    begin D.Step(4271); goto B4271 end;
  B4271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4281;
    D.Enter(2,D.Frame^);
    Exit;
  B4281:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B4282, B4294, B4297, B4298, B4305, B4309, B4310, B4316, B4321, B4324, B4329, B4334, B4339, B4344;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4282: goto B4282;
      4294: goto B4294;
      4297: goto B4297;
      4298: goto B4298;
      4305: goto B4305;
      4309: goto B4309;
      4310: goto B4310;
      4316: goto B4316;
      4321: goto B4321;
      4324: goto B4324;
      4329: goto B4329;
      4334: goto B4334;
      4339: goto B4339;
      4344: goto B4344;
    else D.Trap('invalid continuation') end;
  B4282:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(4298); goto B4298 end else begin D.Step(4294); goto B4294 end;
  B4294:
    D.ResultWord(71);
    PC := 4297;
    D.Enter(8,D.Frame^);
    Exit;
  B4297:
    D.ReturnFrame();
    Exit;
  B4298:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4310); goto B4310 end else begin D.Step(4305); goto B4305 end;
  B4305:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v3);
    PC := 4309;
    D.Enter(8,D.Frame^);
    Exit;
  B4309:
    D.ReturnFrame();
    Exit;
  B4310:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4316;
    D.Invoke(D.Target(13),2);
    Exit;
  B4316:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4321;
    D.Invoke(D.Target(11),18);
    Exit;
  B4321:
    PC := 4324;
    D.Invoke(D.Target(11),14);
    Exit;
  B4324:
    D.ResultWord(180);
    PC := 4329;
    D.Invoke(D.Target(9),1);
    Exit;
  B4329:
    D.ResultWord(76);
    PC := 4334;
    D.Invoke(D.Target(9),1);
    Exit;
  B4334:
    D.ResultWord(205);
    PC := 4339;
    D.Invoke(D.Target(9),1);
    Exit;
  B4339:
    D.ResultWord(33);
    PC := 4344;
    D.Invoke(D.Target(9),1);
    Exit;
  B4344:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B4345, B4358, B4362, B4370, B4374, B4380, B4383, B4385, B4392, B4396, B4398, B4404, B4409, B4412, B4417, B4422, B4427, B4432, B4441;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4345: goto B4345;
      4358: goto B4358;
      4362: goto B4362;
      4370: goto B4370;
      4374: goto B4374;
      4380: goto B4380;
      4383: goto B4383;
      4385: goto B4385;
      4392: goto B4392;
      4396: goto B4396;
      4398: goto B4398;
      4404: goto B4404;
      4409: goto B4409;
      4412: goto B4412;
      4417: goto B4417;
      4422: goto B4422;
      4427: goto B4427;
      4432: goto B4432;
      4441: goto B4441;
    else D.Trap('invalid continuation') end;
  B4345:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v2;
    PC := 4358;
    D.Invoke(D.Target(8),1);
    Exit;
  B4358:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 4362;
    D.Invoke(D.Target(8),1);
    Exit;
  B4362:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4370;
    D.Invoke(D.Target(13),1);
    Exit;
  B4370:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4374;
    D.Invoke(D.Target(8),3);
    Exit;
  B4374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(4385); goto B4385 end else begin D.Step(4380); goto B4380 end;
  B4380:
    D.ResultWord(72);
    PC := 4383;
    D.Enter(8,D.Frame^);
    Exit;
  B4383:
    begin D.Step(4432); goto B4432 end;
  B4385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4398); goto B4398 end else begin D.Step(4392); goto B4392 end;
  B4392:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v3);
    PC := 4396;
    D.Enter(8,D.Frame^);
    Exit;
  B4396:
    begin D.Step(4432); goto B4432 end;
  B4398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4404;
    D.Invoke(D.Target(13),2);
    Exit;
  B4404:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4409;
    D.Invoke(D.Target(11),18);
    Exit;
  B4409:
    PC := 4412;
    D.Invoke(D.Target(11),14);
    Exit;
  B4412:
    D.ResultWord(180);
    PC := 4417;
    D.Invoke(D.Target(9),1);
    Exit;
  B4417:
    D.ResultWord(76);
    PC := 4422;
    D.Invoke(D.Target(9),1);
    Exit;
  B4422:
    D.ResultWord(205);
    PC := 4427;
    D.Invoke(D.Target(9),1);
    Exit;
  B4427:
    D.ResultWord(33);
    PC := 4432;
    D.Invoke(D.Target(9),1);
    Exit;
  B4432:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 4441;
    D.Invoke(D.Target(8),3);
    Exit;
  B4441:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4442, B4457, B4463, B4470, B4473, B4474, B4484, B4485, B4490, B4496, B4501, B4507, B4509, B4513, B4524, B4544;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4442: goto B4442;
      4457: goto B4457;
      4463: goto B4463;
      4470: goto B4470;
      4473: goto B4473;
      4474: goto B4474;
      4484: goto B4484;
      4485: goto B4485;
      4490: goto B4490;
      4496: goto B4496;
      4501: goto B4501;
      4507: goto B4507;
      4509: goto B4509;
      4513: goto B4513;
      4524: goto B4524;
      4544: goto B4544;
    else D.Trap('invalid continuation') end;
  B4442:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 = 3);
    if v6=0 then begin D.Step(4485); goto B4485 end else begin D.Step(4457); goto B4457 end;
  B4457:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4485); goto B4485 end else begin D.Step(4463); goto B4463 end;
  B4463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(4474); goto B4474 end else begin D.Step(4470); goto B4470 end;
  B4470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 4473;
    D.Enter(15,D.Frame^);
    Exit;
  B4473:
    D.ReturnFrame();
    Exit;
  B4474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+70;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4484;
    D.Enter(2,D.Frame^);
    Exit;
  B4484:
    D.ReturnFrame();
    Exit;
  B4485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4490;
    D.Invoke(D.Target(13),2);
    Exit;
  B4490:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(4509); goto B4509 end else begin D.Step(4496); goto B4496 end;
  B4496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4501;
    D.Invoke(D.Target(14),2);
    Exit;
  B4501:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4507;
    D.Invoke(D.Target(11),20);
    Exit;
  B4507:
    begin D.Step(4513); goto B4513 end;
  B4509:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(4513); goto B4513 end;
  B4513:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4524;
    D.Invoke(D.Target(11),3);
    Exit;
  B4524:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(24);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+0)] := 255;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 4544;
    D.Invoke(D.Target(11),4);
    Exit;
  B4544:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4547, B4558, B4567, B4577, B4583, B4587, B4591, B4609, B4631, B4634, B4644, B4650, B4655, B4657, B4665, B4673, B4678, B4682;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4547: goto B4547;
      4558: goto B4558;
      4567: goto B4567;
      4577: goto B4577;
      4583: goto B4583;
      4587: goto B4587;
      4591: goto B4591;
      4609: goto B4609;
      4631: goto B4631;
      4634: goto B4634;
      4644: goto B4644;
      4650: goto B4650;
      4655: goto B4655;
      4657: goto B4657;
      4665: goto B4665;
      4673: goto B4673;
      4678: goto B4678;
      4682: goto B4682;
    else D.Trap('invalid continuation') end;
  B4547:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if v5=0 then begin D.Step(4587); goto B4587 end else begin D.Step(4558); goto B4558 end;
  B4558:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4567;
    D.Invoke(D.Target(14),1);
    Exit;
  B4567:
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4577;
    D.Invoke(D.Target(11),20);
    Exit;
  B4577:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4587); goto B4587 end else begin D.Step(4583); goto B4583 end;
  B4583:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4587); goto B4587 end;
  B4587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4591;
    D.Invoke(D.Target(11),21);
    Exit;
  B4591:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    if (v4<0) or (v4>2) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v4;
    PC := 4609;
    D.Invoke(D.Target(11),13);
    Exit;
  B4609:
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := D.ExternalWord(D.Target(11),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>2) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+1)] := 4;
    v6 := D.Words[D.Global(6)];
    D.ResultWord(v6);
    PC := 4631;
    D.Invoke(D.Target(11),22);
    Exit;
  B4631:
    PC := 4634;
    D.Invoke(D.Target(11),13);
    Exit;
  B4634:
    v1 := D.ExternalAddress(D.Target(11),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(4657); goto B4657 end else begin D.Step(4644); goto B4644 end;
  B4644:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4650;
    D.Invoke(D.Target(13),2);
    Exit;
  B4650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4655;
    D.Invoke(D.Target(11),24);
    Exit;
  B4655:
    begin D.Step(4665); goto B4665 end;
  B4657:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 4665;
    D.Invoke(D.Target(11),24);
    Exit;
  B4665:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4673;
    D.Invoke(D.Target(14),10);
    Exit;
  B4673:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4678;
    D.Invoke(D.Target(11),24);
    Exit;
  B4678:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4682;
    D.Enter(29,D.Frame^);
    Exit;
  B4682:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B4683, B4698, B4704, B4706, B4712, B4717, B4725, B4730, B4734, B4735, B4741, B4747, B4749, B4755, B4761, B4768, B4773, B4775, B4784, B4790, B4794, B4799, B4809, B4810, B4815, B4816, B4827;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4683: goto B4683;
      4698: goto B4698;
      4704: goto B4704;
      4706: goto B4706;
      4712: goto B4712;
      4717: goto B4717;
      4725: goto B4725;
      4730: goto B4730;
      4734: goto B4734;
      4735: goto B4735;
      4741: goto B4741;
      4747: goto B4747;
      4749: goto B4749;
      4755: goto B4755;
      4761: goto B4761;
      4768: goto B4768;
      4773: goto B4773;
      4775: goto B4775;
      4784: goto B4784;
      4790: goto B4790;
      4794: goto B4794;
      4799: goto B4799;
      4809: goto B4809;
      4810: goto B4810;
      4815: goto B4815;
      4816: goto B4816;
      4827: goto B4827;
    else D.Trap('invalid continuation') end;
  B4683:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(4735); goto B4735 end else begin D.Step(4698); goto B4698 end;
  B4698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4704;
    D.Invoke(D.Target(10),9);
    Exit;
  B4704:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4735); goto B4735 end else begin D.Step(4706); goto B4706 end;
  B4706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4712;
    D.Invoke(D.Target(14),12);
    Exit;
  B4712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4717;
    D.Invoke(D.Target(11),24);
    Exit;
  B4717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4725;
    D.Invoke(D.Target(14),10);
    Exit;
  B4725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4730;
    D.Invoke(D.Target(11),24);
    Exit;
  B4730:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4734;
    D.Enter(29,D.Frame^);
    Exit;
  B4734:
    D.ReturnFrame();
    Exit;
  B4735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4816); goto B4816 end else begin D.Step(4741); goto B4741 end;
  B4741:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4747;
    D.Invoke(D.Target(10),7);
    Exit;
  B4747:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4816); goto B4816 end else begin D.Step(4749); goto B4749 end;
  B4749:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4755;
    D.Invoke(D.Target(14),18);
    Exit;
  B4755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4773); goto B4773 end end else begin D.Step(4761); goto B4761 end;
  B4761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 1);
    if v4=0 then begin D.Step(4810); goto B4810 end else begin D.Step(4768); goto B4768 end;
  B4768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 <= 0);
    D.ResultWord(v4);
    begin D.Step(4773); goto B4773 end;
  B4773:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4810); goto B4810 end else begin D.Step(4775); goto B4775 end;
  B4775:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 4784;
    D.Invoke(D.Target(11),20);
    Exit;
  B4784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4794); goto B4794 end else begin D.Step(4790); goto B4790 end;
  B4790:
    v1 := D.ExternalAddress(D.Target(11),4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4794); goto B4794 end;
  B4794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4799;
    D.Invoke(D.Target(14),1);
    Exit;
  B4799:
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 4809;
    D.Invoke(D.Target(11),20);
    Exit;
  B4809:
    D.ReturnFrame();
    Exit;
  B4810:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4815;
    D.Enter(30,D.Frame^);
    Exit;
  B4815:
    D.ReturnFrame();
    Exit;
  B4816:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+75;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4827;
    D.Enter(2,D.Frame^);
    Exit;
  B4827:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B4828, B4840, B4846, B4848, B4854, B4859, B4860, B4871;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4828: goto B4828;
      4840: goto B4840;
      4846: goto B4846;
      4848: goto B4848;
      4854: goto B4854;
      4859: goto B4859;
      4860: goto B4860;
      4871: goto B4871;
    else D.Trap('invalid continuation') end;
  B4828:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(4860); goto B4860 end else begin D.Step(4840); goto B4840 end;
  B4840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4846;
    D.Invoke(D.Target(10),7);
    Exit;
  B4846:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4860); goto B4860 end else begin D.Step(4848); goto B4848 end;
  B4848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4854;
    D.Invoke(D.Target(14),18);
    Exit;
  B4854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4859;
    D.Enter(30,D.Frame^);
    Exit;
  B4859:
    D.ReturnFrame();
    Exit;
  B4860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+82;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4871;
    D.Enter(2,D.Frame^);
    Exit;
  B4871:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4872, B4884, B4890, B4892, B4898, B4903, B4911, B4916, B4920, B4921, B4927, B4933, B4935, B4941, B4946, B4947, B4958;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4872: goto B4872;
      4884: goto B4884;
      4890: goto B4890;
      4892: goto B4892;
      4898: goto B4898;
      4903: goto B4903;
      4911: goto B4911;
      4916: goto B4916;
      4920: goto B4920;
      4921: goto B4921;
      4927: goto B4927;
      4933: goto B4933;
      4935: goto B4935;
      4941: goto B4941;
      4946: goto B4946;
      4947: goto B4947;
      4958: goto B4958;
    else D.Trap('invalid continuation') end;
  B4872:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(4921); goto B4921 end else begin D.Step(4884); goto B4884 end;
  B4884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4890;
    D.Invoke(D.Target(10),9);
    Exit;
  B4890:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4921); goto B4921 end else begin D.Step(4892); goto B4892 end;
  B4892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4898;
    D.Invoke(D.Target(14),12);
    Exit;
  B4898:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4903;
    D.Invoke(D.Target(11),24);
    Exit;
  B4903:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4911;
    D.Invoke(D.Target(14),10);
    Exit;
  B4911:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4916;
    D.Invoke(D.Target(11),24);
    Exit;
  B4916:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4920;
    D.Enter(29,D.Frame^);
    Exit;
  B4920:
    D.ReturnFrame();
    Exit;
  B4921:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(4947); goto B4947 end else begin D.Step(4927); goto B4927 end;
  B4927:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4933;
    D.Invoke(D.Target(10),7);
    Exit;
  B4933:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4947); goto B4947 end else begin D.Step(4935); goto B4935 end;
  B4935:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4941;
    D.Invoke(D.Target(14),18);
    Exit;
  B4941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4946;
    D.Enter(30,D.Frame^);
    Exit;
  B4946:
    D.ReturnFrame();
    Exit;
  B4947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Pool()+89;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4958;
    D.Enter(2,D.Frame^);
    Exit;
  B4958:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B4959, B4979, B4982, B4984, B4986, B4998, B5001, B5006, B5008, B5013, B5019, B5021, B5023, B5026, B5031, B5033, B5038, B5041, B5043, B5045, B5047, B5050, B5052, B5055, B5057, B5060, B5062, B5066, B5068, B5072, B5074, B5077, B5079, B5083, B5085, B5089, B5091, B5094, B5096, B5099, B5101, B5104, B5106, B5109, B5111, B5114, B5116, B5117, B5127, B5132, B5142, B5147, B5157;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4959: goto B4959;
      4979: goto B4979;
      4982: goto B4982;
      4984: goto B4984;
      4986: goto B4986;
      4998: goto B4998;
      5001: goto B5001;
      5006: goto B5006;
      5008: goto B5008;
      5013: goto B5013;
      5019: goto B5019;
      5021: goto B5021;
      5023: goto B5023;
      5026: goto B5026;
      5031: goto B5031;
      5033: goto B5033;
      5038: goto B5038;
      5041: goto B5041;
      5043: goto B5043;
      5045: goto B5045;
      5047: goto B5047;
      5050: goto B5050;
      5052: goto B5052;
      5055: goto B5055;
      5057: goto B5057;
      5060: goto B5060;
      5062: goto B5062;
      5066: goto B5066;
      5068: goto B5068;
      5072: goto B5072;
      5074: goto B5074;
      5077: goto B5077;
      5079: goto B5079;
      5083: goto B5083;
      5085: goto B5085;
      5089: goto B5089;
      5091: goto B5091;
      5094: goto B5094;
      5096: goto B5096;
      5099: goto B5099;
      5101: goto B5101;
      5104: goto B5104;
      5106: goto B5106;
      5109: goto B5109;
      5111: goto B5111;
      5114: goto B5114;
      5116: goto B5116;
      5117: goto B5117;
      5127: goto B5127;
      5132: goto B5132;
      5142: goto B5142;
      5147: goto B5147;
      5157: goto B5157;
    else D.Trap('invalid continuation') end;
  B4959:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+96;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (4));
    v8 := Ord((v7>=0) and (v7<=88));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(5116); goto B5116 end else begin D.Step(4979); goto B4979 end;
  B4979:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4982:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4984;
    D.Enter(9,D.Frame^);
    Exit;
  B4984:
    begin D.Step(5127); goto B5127 end;
  B4986:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    D.Words[D.Global(4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+6)] := 2147483520;
    begin D.Step(5127); goto B5127 end;
  B4998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5001); goto B5001 end;
  B5001:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5127); goto B5127 end else begin D.Step(5006); goto B5006 end;
  B5006:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5008;
    D.Enter(4,D.Frame^);
    Exit;
  B5008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5001); goto B5001 end;
  B5013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    begin D.Step(5127); goto B5127 end;
  B5019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5021;
    D.Enter(13,D.Frame^);
    Exit;
  B5021:
    begin D.Step(5127); goto B5127 end;
  B5023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5026); goto B5026 end;
  B5026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5127); goto B5127 end else begin D.Step(5031); goto B5031 end;
  B5031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5033;
    D.Enter(4,D.Frame^);
    Exit;
  B5033:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5026); goto B5026 end;
  B5038:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5041;
    D.Enter(16,D.Frame^);
    Exit;
  B5041:
    begin D.Step(5127); goto B5127 end;
  B5043:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5045;
    D.Enter(11,D.Frame^);
    Exit;
  B5045:
    begin D.Step(5127); goto B5127 end;
  B5047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5050;
    D.Enter(17,D.Frame^);
    Exit;
  B5050:
    begin D.Step(5127); goto B5127 end;
  B5052:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5055;
    D.Enter(19,D.Frame^);
    Exit;
  B5055:
    begin D.Step(5127); goto B5127 end;
  B5057:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5060;
    D.Enter(20,D.Frame^);
    Exit;
  B5060:
    begin D.Step(5127); goto B5127 end;
  B5062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 5066;
    D.Enter(26,D.Frame^);
    Exit;
  B5066:
    begin D.Step(5127); goto B5127 end;
  B5068:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 5072;
    D.Enter(26,D.Frame^);
    Exit;
  B5072:
    begin D.Step(5127); goto B5127 end;
  B5074:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5077;
    D.Enter(21,D.Frame^);
    Exit;
  B5077:
    begin D.Step(5127); goto B5127 end;
  B5079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 5083;
    D.Enter(25,D.Frame^);
    Exit;
  B5083:
    begin D.Step(5127); goto B5127 end;
  B5085:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 5089;
    D.Enter(25,D.Frame^);
    Exit;
  B5089:
    begin D.Step(5127); goto B5127 end;
  B5091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5094;
    D.Enter(27,D.Frame^);
    Exit;
  B5094:
    begin D.Step(5127); goto B5127 end;
  B5096:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5099;
    D.Enter(28,D.Frame^);
    Exit;
  B5099:
    begin D.Step(5127); goto B5127 end;
  B5101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5104;
    D.Enter(31,D.Frame^);
    Exit;
  B5104:
    begin D.Step(5127); goto B5127 end;
  B5106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5109;
    D.Enter(32,D.Frame^);
    Exit;
  B5109:
    begin D.Step(5127); goto B5127 end;
  B5111:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5114;
    D.Enter(33,D.Frame^);
    Exit;
  B5114:
    begin D.Step(5127); goto B5127 end;
  B5116:
    v1 := D.Argument();
    begin D.Step(5117); goto B5117 end;
  B5117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5127;
    D.Enter(2,D.Frame^);
    Exit;
  B5127:
    v1 := D.ExternalWord(D.Target(11),4);
    if v1=0 then begin D.Step(5142); goto B5142 end else begin D.Step(5132); goto B5132 end;
  B5132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5142;
    D.Enter(2,D.Frame^);
    Exit;
  B5142:
    v1 := D.ExternalWord(D.Target(12),2);
    if v1=0 then begin D.Step(5157); goto B5157 end else begin D.Step(5147); goto B5147 end;
  B5147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5157;
    D.Enter(2,D.Frame^);
    Exit;
  B5157:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B5158, B5164, B5169, B5174, B5179, B5184, B5188, B5189, B5207, B5212, B5217, B5222, B5227, B5231, B5236, B5241, B5246, B5250, B5256, B5260, B5265, B5270, B5275;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5158: goto B5158;
      5164: goto B5164;
      5169: goto B5169;
      5174: goto B5174;
      5179: goto B5179;
      5184: goto B5184;
      5188: goto B5188;
      5189: goto B5189;
      5207: goto B5207;
      5212: goto B5212;
      5217: goto B5217;
      5222: goto B5222;
      5227: goto B5227;
      5231: goto B5231;
      5236: goto B5236;
      5241: goto B5241;
      5246: goto B5246;
      5250: goto B5250;
      5256: goto B5256;
      5260: goto B5260;
      5265: goto B5265;
      5270: goto B5270;
      5275: goto B5275;
    else D.Trap('invalid continuation') end;
  B5158:
    D.Reserve(1);
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5189); goto B5189 end else begin D.Step(5164); goto B5164 end;
  B5164:
    D.ResultWord(30);
    PC := 5169;
    D.Invoke(D.Target(9),1);
    Exit;
  B5169:
    D.ResultWord(46);
    PC := 5174;
    D.Invoke(D.Target(9),1);
    Exit;
  B5174:
    D.ResultWord(142);
    PC := 5179;
    D.Invoke(D.Target(9),1);
    Exit;
  B5179:
    D.ResultWord(30);
    PC := 5184;
    D.Invoke(D.Target(9),1);
    Exit;
  B5184:
    D.ResultWord(0);
    PC := 5188;
    D.Invoke(D.Target(9),2);
    Exit;
  B5188:
    D.ReturnFrame();
    Exit;
  B5189:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+5)];
    if v8=0 then begin D.Step(5231); goto B5231 end else begin D.Step(5207); goto B5207 end;
  B5207:
    D.ResultWord(30);
    PC := 5212;
    D.Invoke(D.Target(9),1);
    Exit;
  B5212:
    D.ResultWord(46);
    PC := 5217;
    D.Invoke(D.Target(9),1);
    Exit;
  B5217:
    D.ResultWord(142);
    PC := 5222;
    D.Invoke(D.Target(9),1);
    Exit;
  B5222:
    D.ResultWord(30);
    PC := 5227;
    D.Invoke(D.Target(9),1);
    Exit;
  B5227:
    D.ResultWord(0);
    PC := 5231;
    D.Invoke(D.Target(9),2);
    Exit;
  B5231:
    D.ResultWord(85);
    PC := 5236;
    D.Invoke(D.Target(9),1);
    Exit;
  B5236:
    D.ResultWord(139);
    PC := 5241;
    D.Invoke(D.Target(9),1);
    Exit;
  B5241:
    D.ResultWord(236);
    PC := 5246;
    D.Invoke(D.Target(9),1);
    Exit;
  B5246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(5275); goto B5275 end else begin D.Step(5250); goto B5250 end;
  B5250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(5260); goto B5260 end else begin D.Step(5256); goto B5256 end;
  B5256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(5260); goto B5260 end;
  B5260:
    D.ResultWord(129);
    PC := 5265;
    D.Invoke(D.Target(9),1);
    Exit;
  B5265:
    D.ResultWord(236);
    PC := 5270;
    D.Invoke(D.Target(9),1);
    Exit;
  B5270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5275;
    D.Invoke(D.Target(9),2);
    Exit;
  B5275:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B5276, B5282, B5287, B5292, B5297, B5301, B5306, B5311, B5315, B5320, B5325, B5330, B5335, B5340, B5346, B5351, B5356, B5362, B5367, B5372, B5377, B5382, B5387, B5392, B5397, B5402;
  var v1, v2: LongInt;
  begin
    case PC of
      5276: goto B5276;
      5282: goto B5282;
      5287: goto B5287;
      5292: goto B5292;
      5297: goto B5297;
      5301: goto B5301;
      5306: goto B5306;
      5311: goto B5311;
      5315: goto B5315;
      5320: goto B5320;
      5325: goto B5325;
      5330: goto B5330;
      5335: goto B5335;
      5340: goto B5340;
      5346: goto B5346;
      5351: goto B5351;
      5356: goto B5356;
      5362: goto B5362;
      5367: goto B5367;
      5372: goto B5372;
      5377: goto B5377;
      5382: goto B5382;
      5387: goto B5387;
      5392: goto B5392;
      5397: goto B5397;
      5402: goto B5402;
    else D.Trap('invalid continuation') end;
  B5276:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(43);
    PC := 5282;
    D.Invoke(D.Target(9),1);
    Exit;
  B5282:
    D.ResultWord(225);
    PC := 5287;
    D.Invoke(D.Target(9),1);
    Exit;
  B5287:
    D.ResultWord(139);
    PC := 5292;
    D.Invoke(D.Target(9),1);
    Exit;
  B5292:
    D.ResultWord(182);
    PC := 5297;
    D.Invoke(D.Target(9),1);
    Exit;
  B5297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5301;
    D.Invoke(D.Target(9),2);
    Exit;
  B5301:
    D.ResultWord(137);
    PC := 5306;
    D.Invoke(D.Target(9),1);
    Exit;
  B5306:
    D.ResultWord(166);
    PC := 5311;
    D.Invoke(D.Target(9),1);
    Exit;
  B5311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5315;
    D.Invoke(D.Target(9),2);
    Exit;
  B5315:
    D.ResultWord(139);
    PC := 5320;
    D.Invoke(D.Target(9),1);
    Exit;
  B5320:
    D.ResultWord(252);
    PC := 5325;
    D.Invoke(D.Target(9),1);
    Exit;
  B5325:
    D.ResultWord(30);
    PC := 5330;
    D.Invoke(D.Target(9),1);
    Exit;
  B5330:
    D.ResultWord(142);
    PC := 5335;
    D.Invoke(D.Target(9),1);
    Exit;
  B5335:
    D.ResultWord(158);
    PC := 5340;
    D.Invoke(D.Target(9),1);
    Exit;
  B5340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 5346;
    D.Invoke(D.Target(9),2);
    Exit;
  B5346:
    D.ResultWord(140);
    PC := 5351;
    D.Invoke(D.Target(9),1);
    Exit;
  B5351:
    D.ResultWord(150);
    PC := 5356;
    D.Invoke(D.Target(9),1);
    Exit;
  B5356:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 5362;
    D.Invoke(D.Target(9),2);
    Exit;
  B5362:
    D.ResultWord(140);
    PC := 5367;
    D.Invoke(D.Target(9),1);
    Exit;
  B5367:
    D.ResultWord(211);
    PC := 5372;
    D.Invoke(D.Target(9),1);
    Exit;
  B5372:
    D.ResultWord(142);
    PC := 5377;
    D.Invoke(D.Target(9),1);
    Exit;
  B5377:
    D.ResultWord(195);
    PC := 5382;
    D.Invoke(D.Target(9),1);
    Exit;
  B5382:
    D.ResultWord(252);
    PC := 5387;
    D.Invoke(D.Target(9),1);
    Exit;
  B5387:
    D.ResultWord(242);
    PC := 5392;
    D.Invoke(D.Target(9),1);
    Exit;
  B5392:
    D.ResultWord(164);
    PC := 5397;
    D.Invoke(D.Target(9),1);
    Exit;
  B5397:
    D.ResultWord(31);
    PC := 5402;
    D.Invoke(D.Target(9),1);
    Exit;
  B5402:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B5403, B5416, B5417, B5422, B5428, B5434, B5436, B5439, B5447, B5457, B5459, B5467, B5475, B5479, B5481, B5498, B5501, B5521, B5527, B5533, B5536, B5542, B5547, B5551, B5555, B5560, B5566, B5571, B5576, B5581, B5586, B5591, B5596, B5598, B5603, B5607, B5611, B5616, B5622, B5625, B5627, B5644, B5659, B5662, B5682, B5687, B5693, B5696, B5701, B5706, B5709, B5715;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      5403: goto B5403;
      5416: goto B5416;
      5417: goto B5417;
      5422: goto B5422;
      5428: goto B5428;
      5434: goto B5434;
      5436: goto B5436;
      5439: goto B5439;
      5447: goto B5447;
      5457: goto B5457;
      5459: goto B5459;
      5467: goto B5467;
      5475: goto B5475;
      5479: goto B5479;
      5481: goto B5481;
      5498: goto B5498;
      5501: goto B5501;
      5521: goto B5521;
      5527: goto B5527;
      5533: goto B5533;
      5536: goto B5536;
      5542: goto B5542;
      5547: goto B5547;
      5551: goto B5551;
      5555: goto B5555;
      5560: goto B5560;
      5566: goto B5566;
      5571: goto B5571;
      5576: goto B5576;
      5581: goto B5581;
      5586: goto B5586;
      5591: goto B5591;
      5596: goto B5596;
      5598: goto B5598;
      5603: goto B5603;
      5607: goto B5607;
      5611: goto B5611;
      5616: goto B5616;
      5622: goto B5622;
      5625: goto B5625;
      5627: goto B5627;
      5644: goto B5644;
      5659: goto B5659;
      5662: goto B5662;
      5682: goto B5682;
      5687: goto B5687;
      5693: goto B5693;
      5696: goto B5696;
      5701: goto B5701;
      5706: goto B5706;
      5709: goto B5709;
      5715: goto B5715;
    else D.Trap('invalid continuation') end;
  B5403:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5417); goto B5417 end else begin D.Step(5416); goto B5416 end;
  B5416:
    D.ReturnFrame();
    Exit;
  B5417:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(5422); goto B5422 end;
  B5422:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5715); goto B5715 end else begin D.Step(5428); goto B5428 end;
  B5428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 6);
    if v3=0 then begin D.Step(5439); goto B5439 end else begin D.Step(5434); goto B5434 end;
  B5434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5436;
    D.Enter(4,D.Frame^);
    Exit;
  B5436:
    begin D.Step(5709); goto B5709 end;
  B5439:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(5459); goto B5459 end else begin D.Step(5447); goto B5447 end;
  B5447:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5457;
    D.Enter(2,D.Frame^);
    Exit;
  B5457:
    begin D.Step(5709); goto B5709 end;
  B5459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 27);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5709); goto B5709 end else begin D.Step(5467); goto B5467 end;
  B5467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 28);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5709); goto B5709 end else begin D.Step(5475); goto B5475 end;
  B5475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5479;
    D.Invoke(D.Target(10),10);
    Exit;
  B5479:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5627); goto B5627 end else begin D.Step(5481); goto B5481 end;
  B5481:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 <> 14);
    if v8=0 then begin D.Step(5501); goto B5501 end else begin D.Step(5498); goto B5498 end;
  B5498:
    D.Trap('TRAP 72');
    Exit;
  B5501:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+6);
    v9 := D.Words[D.Global(5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5521;
    D.Invoke(D.Target(11),9);
    Exit;
  B5521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5527;
    D.Invoke(D.Target(14),10);
    Exit;
  B5527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(5536); goto B5536 end else begin D.Step(5533); goto B5533 end;
  B5533:
    D.Trap('TRAP 72');
    Exit;
  B5536:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(5598); goto B5598 end else begin D.Step(5542); goto B5542 end;
  B5542:
    D.ResultWord(184);
    PC := 5547;
    D.Invoke(D.Target(9),1);
    Exit;
  B5547:
    D.ResultWord(1);
    PC := 5551;
    D.Invoke(D.Target(9),2);
    Exit;
  B5551:
    D.ResultWord(3);
    PC := 5555;
    D.Invoke(D.Target(9),1);
    Exit;
  B5555:
    D.ResultWord(134);
    PC := 5560;
    D.Invoke(D.Target(9),1);
    Exit;
  B5560:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 5566;
    D.Invoke(D.Target(9),2);
    Exit;
  B5566:
    D.ResultWord(185);
    PC := 5571;
    D.Invoke(D.Target(9),1);
    Exit;
  B5571:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5576;
    D.Invoke(D.Target(9),2);
    Exit;
  B5576:
    D.ResultWord(247);
    PC := 5581;
    D.Invoke(D.Target(9),1);
    Exit;
  B5581:
    D.ResultWord(225);
    PC := 5586;
    D.Invoke(D.Target(9),1);
    Exit;
  B5586:
    D.ResultWord(139);
    PC := 5591;
    D.Invoke(D.Target(9),1);
    Exit;
  B5591:
    D.ResultWord(200);
    PC := 5596;
    D.Invoke(D.Target(9),1);
    Exit;
  B5596:
    begin D.Step(5622); goto B5622 end;
  B5598:
    D.ResultWord(185);
    PC := 5603;
    D.Invoke(D.Target(9),1);
    Exit;
  B5603:
    D.ResultWord(1);
    PC := 5607;
    D.Invoke(D.Target(9),2);
    Exit;
  B5607:
    D.ResultWord(3);
    PC := 5611;
    D.Invoke(D.Target(9),1);
    Exit;
  B5611:
    D.ResultWord(142);
    PC := 5616;
    D.Invoke(D.Target(9),1);
    Exit;
  B5616:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 5622;
    D.Invoke(D.Target(9),2);
    Exit;
  B5622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5625;
    D.Enter(36,D.Frame^);
    Exit;
  B5625:
    begin D.Step(5709); goto B5709 end;
  B5627:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 15);
    if v8=0 then begin D.Step(5709); goto B5709 end else begin D.Step(5644); goto B5644 end;
  B5644:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+2)];
    if v7=0 then begin D.Step(5662); goto B5662 end else begin D.Step(5659); goto B5659 end;
  B5659:
    D.Trap('TRAP 72');
    Exit;
  B5662:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(10),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+6);
    v9 := D.Words[D.Global(5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5682;
    D.Invoke(D.Target(11),9);
    Exit;
  B5682:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5687;
    D.Invoke(D.Target(14),10);
    Exit;
  B5687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(5696); goto B5696 end else begin D.Step(5693); goto B5693 end;
  B5693:
    D.Trap('TRAP 72');
    Exit;
  B5696:
    D.ResultWord(185);
    PC := 5701;
    D.Invoke(D.Target(9),1);
    Exit;
  B5701:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 5706;
    D.Invoke(D.Target(9),2);
    Exit;
  B5706:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5709;
    D.Enter(36,D.Frame^);
    Exit;
  B5709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5422); goto B5422 end;
  B5715:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B5716, B5727, B5730, B5733, B5738, B5740, B5745, B5749, B5754, B5759, B5760, B5768, B5771, B5772, B5773, B5774;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5716: goto B5716;
      5727: goto B5727;
      5730: goto B5730;
      5733: goto B5733;
      5738: goto B5738;
      5740: goto B5740;
      5745: goto B5745;
      5749: goto B5749;
      5754: goto B5754;
      5759: goto B5759;
      5760: goto B5760;
      5768: goto B5768;
      5771: goto B5771;
      5772: goto B5772;
      5773: goto B5773;
      5774: goto B5774;
    else D.Trap('invalid continuation') end;
  B5716:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 70);
    if v3=0 then begin D.Step(5730); goto B5730 end else begin D.Step(5727); goto B5727 end;
  B5727:
    D.Trap('TRAP 72');
    Exit;
  B5730:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5733); goto B5733 end;
  B5733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5745); goto B5745 end else begin D.Step(5738); goto B5738 end;
  B5738:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5740;
    D.Enter(4,D.Frame^);
    Exit;
  B5740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(5733); goto B5733 end;
  B5745:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5760); goto B5760 end else begin D.Step(5749); goto B5749 end;
  B5749:
    D.ResultWord(31);
    PC := 5754;
    D.Invoke(D.Target(9),1);
    Exit;
  B5754:
    D.ResultWord(203);
    PC := 5759;
    D.Invoke(D.Target(9),1);
    Exit;
  B5759:
    D.ReturnFrame();
    Exit;
  B5760:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(5773); goto B5773 end else begin D.Step(5768); goto B5768 end;
  B5768:
    D.ResultWord(70);
    PC := 5771;
    D.Enter(8,D.Frame^);
    Exit;
  B5771:
    PC := 5772;
    D.Enter(12,D.Frame^);
    Exit;
  B5772:
    D.ReturnFrame();
    Exit;
  B5773:
    PC := 5774;
    D.Enter(12,D.Frame^);
    Exit;
  B5774:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B5775, B5786, B5789, B5796, B5799, B5806, B5809, B5825, B5828, B5852, B5857, B5859, B5862, B5867, B5869, B5871, B5879;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5775: goto B5775;
      5786: goto B5786;
      5789: goto B5789;
      5796: goto B5796;
      5799: goto B5799;
      5806: goto B5806;
      5809: goto B5809;
      5825: goto B5825;
      5828: goto B5828;
      5852: goto B5852;
      5857: goto B5857;
      5859: goto B5859;
      5862: goto B5862;
      5867: goto B5867;
      5869: goto B5869;
      5871: goto B5871;
      5879: goto B5879;
    else D.Trap('invalid continuation') end;
  B5775:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(5789); goto B5789 end else begin D.Step(5786); goto B5786 end;
  B5786:
    D.Trap('TRAP 72');
    Exit;
  B5789:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 70);
    if v3=0 then begin D.Step(5799); goto B5799 end else begin D.Step(5796); goto B5796 end;
  B5796:
    D.Trap('TRAP 72');
    Exit;
  B5799:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(5809); goto B5809 end else begin D.Step(5806); goto B5806 end;
  B5806:
    D.Trap('TRAP 72');
    Exit;
  B5809:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=0 then begin D.Step(5828); goto B5828 end else begin D.Step(5825); goto B5825 end;
  B5825:
    D.Trap('TRAP 72');
    Exit;
  B5828:
    v1 := D.ExternalWord(D.Target(10),11);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(10),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (3 and 31));
    v7 := LongInt(Int64(v1) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Global(5)] := v8;
    D.Words[D.Global(2)] := 0;
    D.Words[D.ExternalAddress(D.Target(8),2)] := 2147483520;
    PC := 5852;
    D.Invoke(D.Target(8),1);
    Exit;
  B5852:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    PC := 5857;
    D.Invoke(D.Target(8),3);
    Exit;
  B5857:
    PC := 5859;
    D.Enter(37,D.Frame^);
    Exit;
  B5859:
    PC := 5862;
    D.Invoke(D.Target(8),1);
    Exit;
  B5862:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 5867;
    D.Invoke(D.Target(8),3);
    Exit;
  B5867:
    PC := 5869;
    D.Enter(34,D.Frame^);
    Exit;
  B5869:
    PC := 5871;
    D.Enter(35,D.Frame^);
    Exit;
  B5871:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    PC := 5879;
    D.Invoke(D.Target(8),2);
    Exit;
  B5879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B5881, B5899, B5904, B5915, B5927, B5933, B5937, B5959, B5975;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5881: goto B5881;
      5899: goto B5899;
      5904: goto B5904;
      5915: goto B5915;
      5927: goto B5927;
      5933: goto B5933;
      5937: goto B5937;
      5959: goto B5959;
      5975: goto B5975;
    else D.Trap('invalid continuation') end;
  B5881:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(3)] := v3;
    D.Words[D.Check(Int64(v3)+6)] := 2147483520;
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) + (6));
    D.Words[D.Global(4)] := v5;
    begin D.Step(5899); goto B5899 end;
  B5899:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(5975); goto B5975 end else begin D.Step(5904); goto B5904 end;
  B5904:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(79);
    PC := 5915;
    D.IndirectCall();
    Exit;
  B5915:
    v1 := D.Pool()+185;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 5927;
    D.Invoke(D.Target(3),5);
    Exit;
  B5927:
    D.Release(1);
    D.ResultWord(0);
    PC := 5933;
    D.Invoke(D.Target(3),13);
    Exit;
  B5933:
    D.ResultWord(13);
    PC := 5937;
    D.Invoke(D.Target(3),1);
    Exit;
  B5937:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.ExternalAddress(D.Target(11),3)] := v2;
    v3 := D.ExternalWord(D.Target(10),11);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(10),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (3 and 31));
    v9 := LongInt(Int64(v3) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    PC := 5959;
    D.Enter(38,D.Frame^);
    Exit;
  B5959:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(8),3);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(8),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+(v3))] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Global(3)] := v7;
    begin D.Step(5899); goto B5899 end;
  B5975:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B5976;
  var v1, v2: LongInt;
  begin
    case PC of
      5976: goto B5976;
    else D.Trap('invalid continuation') end;
  B5976:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Token(0,16);
    D.Words[D.ExternalAddress(D.Target(13),2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    156..227: Routine2;
    228..263: Routine3;
    264..347: Routine5;
    349..452: Routine6;
    454..475: Routine7;
    476..503: Routine8;
    504..599: Routine9;
    600..979: Routine10;
    980..1023: Routine11;
    1024..1144: Routine12;
    1145..1192: Routine13;
    1193..1561: Routine14;
    1562..1835: Routine15;
    1836..2176: Routine16;
    2177..2259: Routine17;
    2260..2675: Routine18;
    2676..2852: Routine19;
    2856..2900: Routine20;
    2901..3245: Routine22;
    3246..3353: Routine23;
    3354..3693: Routine21;
    3694..3863: Routine24;
    3864..4089: Routine25;
    4090..4281: Routine26;
    4282..4344: Routine27;
    4345..4441: Routine28;
    4442..4544: Routine29;
    4547..4682: Routine30;
    4683..4827: Routine31;
    4828..4871: Routine32;
    4872..4958: Routine33;
    4959..5157: Routine4;
    5158..5275: Routine34;
    5276..5402: Routine36;
    5403..5715: Routine35;
    5716..5774: Routine37;
    5775..5879: Routine38;
    5881..5975: Routine1;
    5976..5976: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
