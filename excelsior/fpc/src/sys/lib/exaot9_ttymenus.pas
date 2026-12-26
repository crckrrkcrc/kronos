unit ExAot9_ttyMenus;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/ttyMenus.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init9(var Image: TCodeModule);
procedure Run9(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init9(var Image: TCodeModule);
  const DataBytes: array[0..135] of Byte = (
    116,116,121,77,101,110,117,115,0,0,0,0,37,45,42,46,42,115,0,0,11,6,0,0,128,0,0,0,201,0,0,0,
    216,1,0,0,31,2,0,0,105,2,0,0,194,2,0,0,49,3,0,0,81,3,0,0,121,4,0,0,152,4,0,0,
    172,4,0,0,162,4,0,0,182,4,0,0,166,5,0,0,185,5,0,0,211,5,0,0,252,5,0,0,1,6,0,0,
    6,6,0,0,21,1,0,0,126,2,0,0,108,0,0,0,115,0,0,0,122,0,0,0,228,2,0,0,219,4,0,0,
    5,0,0,0,20,0,0,0);

  begin with Image do begin
    Name := 'ttyMenus'; Path := Name+'.pas';
    Pool := 5; Procs := 27; Code := Procs;
    Multi := 1; Extra := 20;
    Globals := 14; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 32;
    Imports[1].Target := 7;
    Imports[2].Target := 37;
    Imports[3].Target := 6;
    Imports[4].Target := 34;
    Imports[5].Target := 56;
    Imports[6].Target := 10;
  end end;

procedure Run9(var PC: Integer; const D: TDirectContext);
  procedure Routine22;
  label B108;
  var v1: LongInt;
  begin
    case PC of
      108: goto B108;
    else D.Trap('invalid continuation') end;
  B108:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B115;
  var v1: LongInt;
  begin
    case PC of
      115: goto B115;
    else D.Trap('invalid continuation') end;
  B115:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),10);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B122;
  begin
    case PC of
      122: goto B122;
    else D.Trap('invalid continuation') end;
  B122:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B128, B147, B157, B158, B167, B183, B189, B191, B192;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      128: goto B128;
      147: goto B147;
      157: goto B157;
      158: goto B158;
      167: goto B167;
      183: goto B183;
      189: goto B189;
      191: goto B191;
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B128:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(167); goto B167 end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Bytes[D.ByteIndex(v5,v3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(158); goto B158 end else begin D.Step(157); goto B157 end;
  B157:
    D.ReturnFrame();
    Exit;
  B158:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(147); goto B147 end else begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 183;
    D.Invoke(D.Target(5),6);
    Exit;
  B183:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(192); goto B192 end else begin D.Step(189); goto B189 end;
  B189:
    PC := 191;
    D.Enter(22,D.Frame^);
    Exit;
  B191:
    D.ReturnFrame();
    Exit;
  B192:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B201, B218, B229, B230, B239, B257, B263, B265, B266;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      201: goto B201;
      218: goto B218;
      229: goto B229;
      230: goto B230;
      239: goto B239;
      257: goto B257;
      263: goto B263;
      265: goto B265;
      266: goto B266;
    else D.Trap('invalid continuation') end;
  B201:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(239); goto B239 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Bytes[D.ByteIndex(v5,v3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(230); goto B230 end else begin D.Step(229); goto B229 end;
  B229:
    D.ReturnFrame();
    Exit;
  B230:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(218); goto B218 end else begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (14));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 257;
    D.Invoke(D.Target(5),6);
    Exit;
  B257:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(266); goto B266 end else begin D.Step(263); goto B263 end;
  B263:
    PC := 265;
    D.Enter(22,D.Frame^);
    Exit;
  B265:
    D.ReturnFrame();
    Exit;
  B266:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+15)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v6,v4)] := Byte(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B277, B288, B294, B296, B297, B358, B363, B367, B372, B376, B407, B410, B412, B413, B417, B423, B426, B428, B429, B435, B441, B451, B457, B460, B462, B463, B469;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      277: goto B277;
      288: goto B288;
      294: goto B294;
      296: goto B296;
      297: goto B297;
      358: goto B358;
      363: goto B363;
      367: goto B367;
      372: goto B372;
      376: goto B376;
      407: goto B407;
      410: goto B410;
      412: goto B412;
      413: goto B413;
      417: goto B417;
      423: goto B423;
      426: goto B426;
      428: goto B428;
      429: goto B429;
      435: goto B435;
      441: goto B441;
      451: goto B451;
      457: goto B457;
      460: goto B460;
      462: goto B462;
      463: goto B463;
      469: goto B469;
    else D.Trap('invalid continuation') end;
  B277:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 288;
    D.Invoke(D.Target(5),4);
    Exit;
  B288:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(297); goto B297 end else begin D.Step(294); goto B294 end;
  B294:
    PC := 296;
    D.Enter(22,D.Frame^);
    Exit;
  B296:
    D.ReturnFrame();
    Exit;
  B297:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := LongInt(Int64(v2) + (8));
    v4 := LongInt(Int64(v3) + (1));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (10));
    v8 := LongInt(Int64(v7) + (1));
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.Words[D.Check(Int64(v7)+0)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (12));
    v12 := LongInt(Int64(v11) + (1));
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.Words[D.Check(Int64(v11)+0)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v14) + (14));
    v16 := LongInt(Int64(v15) + (1));
    v17 := -(1);
    D.Words[D.Check(Int64(v16)+0)] := v17;
    D.Words[D.Check(Int64(v15)+0)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    D.ResultWord(v19);
    D.ResultWord(27);
    PC := 358;
    D.Enter(1,D.Frame^);
    Exit;
  B358:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(139);
    PC := 363;
    D.Enter(2,D.Frame^);
    Exit;
  B363:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 367;
    D.Enter(2,D.Frame^);
    Exit;
  B367:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(30);
    PC := 372;
    D.Enter(2,D.Frame^);
    Exit;
  B372:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 376;
    D.Enter(2,D.Frame^);
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+2)] := 1;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.ExternalWord(D.Target(1),8);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (v10<0) or (v10>2) then D.Trap('range');
    D.Words[D.Check(Int64(v9)+5)] := v10;
    v11 := D.ExternalWord(D.Target(5),2);
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(413); goto B413 end else begin D.Step(407); goto B407 end;
  B407:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 410;
    D.Enter(21,D.Frame^);
    Exit;
  B410:
    PC := 412;
    D.Enter(22,D.Frame^);
    Exit;
  B412:
    D.ReturnFrame();
    Exit;
  B413:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 417;
    D.Invoke(D.Target(1),1);
    Exit;
  B417:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(429); goto B429 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 426;
    D.Enter(21,D.Frame^);
    Exit;
  B426:
    PC := 428;
    D.Enter(23,D.Frame^);
    Exit;
  B428:
    D.ReturnFrame();
    Exit;
  B429:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 435;
    D.Invoke(D.Target(1),30);
    Exit;
  B435:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 441;
    D.Invoke(D.Target(1),28);
    Exit;
  B441:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 451;
    D.Invoke(D.Target(1),8);
    Exit;
  B451:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(463); goto B463 end else begin D.Step(457); goto B457 end;
  B457:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 460;
    D.Enter(21,D.Frame^);
    Exit;
  B460:
    PC := 462;
    D.Enter(23,D.Frame^);
    Exit;
  B462:
    D.ReturnFrame();
    Exit;
  B463:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 469;
    D.Invoke(D.Target(1),29);
    Exit;
  B469:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B472, B484, B485, B489, B495, B498, B513, B520, B526, B542;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      472: goto B472;
      484: goto B484;
      485: goto B485;
      489: goto B489;
      495: goto B495;
      498: goto B498;
      513: goto B513;
      520: goto B520;
      526: goto B526;
      542: goto B542;
    else D.Trap('invalid continuation') end;
  B472:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 <> 1);
    if v4=0 then begin D.Step(485); goto B485 end else begin D.Step(484); goto B484 end;
  B484:
    D.ReturnFrame();
    Exit;
  B485:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(495); goto B495 end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(498); goto B498 end;
  B495:
    D.Words[D.Check(D.Frame^+5)] := 32;
    begin D.Step(498); goto B498 end;
  B498:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v5 >= 1);
    if v6=0 then begin D.Step(542); goto B542 end else begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 520;
    D.Invoke(D.Target(1),13);
    Exit;
  B520:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 526;
    D.Invoke(D.Target(1),20);
    Exit;
  B526:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) + (1));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(513); goto B513 end else begin D.Step(542); goto B542 end;
  B542:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B543, B553, B555, B565, B570, B589, B591, B614, B616;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      543: goto B543;
      553: goto B553;
      555: goto B555;
      565: goto B565;
      570: goto B570;
      589: goto B589;
      591: goto B591;
      614: goto B614;
      616: goto B616;
    else D.Trap('invalid continuation') end;
  B543:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=0 then begin D.Step(555); goto B555 end else begin D.Step(553); goto B553 end;
  B553:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 565;
    D.Invoke(D.Target(1),29);
    Exit;
  B565:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(591); goto B591 end else begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v10) + (v13));
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v14);
    PC := 589;
    D.Invoke(D.Target(1),8);
    Exit;
  B589:
    begin D.Step(614); goto B614 end;
  B591:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(Int64(v5) * (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v8) + (v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := LongInt(Int64(v14) + (v14));
    v16 := LongInt(Int64(1) + (v15));
    D.ResultWord(v2);
    D.ResultWord(v12);
    D.ResultWord(v16);
    PC := 614;
    D.Invoke(D.Target(1),8);
    Exit;
  B614:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 616;
    D.Enter(3,D.Frame^);
    Exit;
  B616:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B617, B635;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      617: goto B617;
      635: goto B635;
    else D.Trap('invalid continuation') end;
  B617:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 635;
    D.Invoke(D.Target(1),36);
    Exit;
  B635:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B638, B645, B658, B671, B684, B697, B703;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      638: goto B638;
      645: goto B645;
      658: goto B658;
      671: goto B671;
      684: goto B684;
      697: goto B697;
      703: goto B703;
    else D.Trap('invalid continuation') end;
  B638:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.ResultWord(v3);
    PC := 645;
    D.Invoke(D.Target(1),2);
    Exit;
  B645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (8));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 658;
    D.Invoke(D.Target(5),6);
    Exit;
  B658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (10));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 671;
    D.Invoke(D.Target(5),6);
    Exit;
  B671:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (12));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 684;
    D.Invoke(D.Target(5),6);
    Exit;
  B684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := LongInt(Int64(v2) + (14));
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 697;
    D.Invoke(D.Target(5),6);
    Exit;
  B697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 703;
    D.Invoke(D.Target(5),5);
    Exit;
  B703:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B706, B716, B724, B725, B739;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      706: goto B706;
      716: goto B716;
      724: goto B724;
      725: goto B725;
      739: goto B739;
    else D.Trap('invalid continuation') end;
  B706:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(725); goto B725 end else begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 724;
    D.Invoke(D.Target(1),13);
    Exit;
  B724:
    D.ReturnFrame();
    Exit;
  B725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 739;
    D.Invoke(D.Target(1),13);
    Exit;
  B739:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B740, B748, B756, B765, B780, B789, B804, B816;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      740: goto B740;
      748: goto B748;
      756: goto B756;
      765: goto B765;
      780: goto B780;
      789: goto B789;
      804: goto B804;
      816: goto B816;
    else D.Trap('invalid continuation') end;
  B740:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if v4=0 then begin D.Step(756); goto B756 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 756;
    D.Invoke(D.Target(1),32);
    Exit;
  B756:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 765;
    D.Invoke(D.Target(1),13);
    Exit;
  B765:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(79);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 780;
    D.Invoke(D.Target(1),17);
    Exit;
  B780:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 789;
    D.Invoke(D.Target(1),13);
    Exit;
  B789:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(79);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 804;
    D.Invoke(D.Target(1),16);
    Exit;
  B804:
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 816;
    D.Invoke(D.Target(1),32);
    Exit;
  B816:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B817, B827, B833, B834, B848;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      817: goto B817;
      827: goto B827;
      833: goto B833;
      834: goto B834;
      848: goto B848;
    else D.Trap('invalid continuation') end;
  B817:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(834); goto B834 end else begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 833;
    D.Enter(25,D.Frame^);
    Exit;
  B833:
    D.ReturnFrame();
    Exit;
  B834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v5) * (v7));
    D.ResultWord(v2);
    D.ResultWord(v8);
    PC := 848;
    D.Enter(25,D.Frame^);
    Exit;
  B848:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B849, B867, B886, B892, B894, B895, B905, B921, B935, B941, B943, B944, B954, B970, B977, B982, B1003, B1005, B1034, B1040, B1042, B1043, B1049, B1064, B1071, B1097, B1102, B1114, B1126, B1140, B1142;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      849: goto B849;
      867: goto B867;
      886: goto B886;
      892: goto B892;
      894: goto B894;
      895: goto B895;
      905: goto B905;
      921: goto B921;
      935: goto B935;
      941: goto B941;
      943: goto B943;
      944: goto B944;
      954: goto B954;
      970: goto B970;
      977: goto B977;
      982: goto B982;
      1003: goto B1003;
      1005: goto B1005;
      1034: goto B1034;
      1040: goto B1040;
      1042: goto B1042;
      1043: goto B1043;
      1049: goto B1049;
      1064: goto B1064;
      1071: goto B1071;
      1097: goto B1097;
      1102: goto B1102;
      1114: goto B1114;
      1126: goto B1126;
      1140: goto B1140;
      1142: goto B1142;
    else D.Trap('invalid continuation') end;
  B849:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^-3)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := Ord(v6 > v8);
    if v9=0 then begin D.Step(970); goto B970 end else begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 886;
    D.Invoke(D.Target(5),6);
    Exit;
  B886:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(895); goto B895 end else begin D.Step(892); goto B892 end;
  B892:
    PC := 894;
    D.Enter(22,D.Frame^);
    Exit;
  B894:
    D.ReturnFrame();
    Exit;
  B895:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(921); goto B921 end else begin D.Step(905); goto B905 end;
  B905:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(905); goto B905 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 935;
    D.Invoke(D.Target(5),6);
    Exit;
  B935:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(944); goto B944 end else begin D.Step(941); goto B941 end;
  B941:
    PC := 943;
    D.Enter(22,D.Frame^);
    Exit;
  B943:
    D.ReturnFrame();
    Exit;
  B944:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(970); goto B970 end else begin D.Step(954); goto B954 end;
  B954:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(954); goto B954 end else begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(1049); goto B1049 end else begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1005); goto B1005 end else begin D.Step(982); goto B982 end;
  B982:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v10) + (v13));
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v14);
    PC := 1003;
    D.Invoke(D.Target(1),8);
    Exit;
  B1003:
    begin D.Step(1034); goto B1034 end;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := LongInt(Int64(v5) * (v7));
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(2) * (v11));
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v9) + (v13));
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v16) + (v16));
    v18 := LongInt(Int64(1) + (v17));
    D.ResultWord(v2);
    D.ResultWord(v14);
    D.ResultWord(v18);
    PC := 1034;
    D.Invoke(D.Target(1),8);
    Exit;
  B1034:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1043); goto B1043 end else begin D.Step(1040); goto B1040 end;
  B1040:
    PC := 1042;
    D.Enter(23,D.Frame^);
    Exit;
  B1042:
    D.ReturnFrame();
    Exit;
  B1043:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1064;
    D.Invoke(D.Target(3),4);
    Exit;
  B1064:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1071;
    D.Enter(6,D.Frame^);
    Exit;
  B1071:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Pool()+3;
    v4 := D.Reserve(3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(Int64(v5)+1)] := v9;
    v10 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+2)] := v10;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 1097;
    D.Invoke(D.Target(1),18);
    Exit;
  B1097:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.ResultWord(v1);
    PC := 1102;
    D.Enter(3,D.Frame^);
    Exit;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=0 then begin D.Step(1142); goto B1142 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.ResultWord(v5);
    D.ResultWord(v3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v6);
    PC := 1126;
    D.Invoke(D.Target(7),2);
    Exit;
  B1126:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (10));
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    D.ResultWord(v9);
    D.ResultWord(v7);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v10);
    PC := 1140;
    D.Invoke(D.Target(7),3);
    Exit;
  B1140:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    begin D.Step(1142); goto B1142 end;
  B1142:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1145, B1158, B1164, B1166, B1167, B1173;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1145: goto B1145;
      1158: goto B1158;
      1164: goto B1164;
      1166: goto B1166;
      1167: goto B1167;
      1173: goto B1173;
    else D.Trap('invalid continuation') end;
  B1145:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1158;
    D.Invoke(D.Target(1),7);
    Exit;
  B1158:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1167); goto B1167 end else begin D.Step(1164); goto B1164 end;
  B1164:
    PC := 1166;
    D.Enter(23,D.Frame^);
    Exit;
  B1166:
    D.ReturnFrame();
    Exit;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1173;
    D.Invoke(D.Target(1),3);
    Exit;
  B1173:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1176, B1183;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1176: goto B1176;
      1183: goto B1183;
    else D.Trap('invalid continuation') end;
  B1176:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1183;
    D.Invoke(D.Target(1),4);
    Exit;
  B1183:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1186, B1193;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1186: goto B1186;
      1193: goto B1193;
    else D.Trap('invalid continuation') end;
  B1186:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1193;
    D.Invoke(D.Target(1),9);
    Exit;
  B1193:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1196, B1203;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1196: goto B1196;
      1203: goto B1203;
    else D.Trap('invalid continuation') end;
  B1196:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1203;
    D.Invoke(D.Target(1),10);
    Exit;
  B1203:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1206, B1218, B1227, B1232, B1241;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1206: goto B1206;
      1218: goto B1218;
      1227: goto B1227;
      1232: goto B1232;
      1241: goto B1241;
    else D.Trap('invalid continuation') end;
  B1206:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1241); goto B1241 end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1232); goto B1232 end else begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1232:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1218); goto B1218 end else begin D.Step(1241); goto B1241 end;
  B1241:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1243, B1257, B1262, B1266, B1271, B1274, B1279, B1287, B1293, B1299, B1302, B1312, B1314, B1324, B1326, B1341, B1351, B1353, B1357, B1367, B1369, B1377, B1384, B1395, B1400, B1406, B1417, B1423, B1432, B1435, B1437, B1440, B1445;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1243: goto B1243;
      1257: goto B1257;
      1262: goto B1262;
      1266: goto B1266;
      1271: goto B1271;
      1274: goto B1274;
      1279: goto B1279;
      1287: goto B1287;
      1293: goto B1293;
      1299: goto B1299;
      1302: goto B1302;
      1312: goto B1312;
      1314: goto B1314;
      1324: goto B1324;
      1326: goto B1326;
      1341: goto B1341;
      1351: goto B1351;
      1353: goto B1353;
      1357: goto B1357;
      1367: goto B1367;
      1369: goto B1369;
      1377: goto B1377;
      1384: goto B1384;
      1395: goto B1395;
      1400: goto B1400;
      1406: goto B1406;
      1417: goto B1417;
      1423: goto B1423;
      1432: goto B1432;
      1435: goto B1435;
      1437: goto B1437;
      1440: goto B1440;
      1445: goto B1445;
    else D.Trap('invalid continuation') end;
  B1243:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1257;
    D.Invoke(D.Target(1),28);
    Exit;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1262;
    D.Invoke(D.Target(1),5);
    Exit;
  B1262:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(1271); goto B1271 end else begin D.Step(1266); goto B1266 end;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1271;
    D.Invoke(D.Target(1),3);
    Exit;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1274;
    D.Enter(7,D.Frame^);
    Exit;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1279); goto B1279 end;
  B1279:
    D.Words[D.Check(D.Frame^+6)] := 128;
    D.Words[D.Check(D.Frame^+7)] := 129;
    begin D.Step(1293); goto B1293 end;
  B1287:
    D.Words[D.Check(D.Frame^+6)] := 131;
    D.Words[D.Check(D.Frame^+7)] := 130;
    begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1299;
    D.Invoke(D.Target(4),1);
    Exit;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1302;
    D.Enter(7,D.Frame^);
    Exit;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v1)+9)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1312;
    D.Enter(13,D.Frame^);
    Exit;
  B1312:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1324); goto B1324 end end else begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(Int64(v1)+11)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1324;
    D.Enter(13,D.Frame^);
    Exit;
  B1324:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1341); goto B1341 end else begin D.Step(1326); goto B1326 end;
  B1326:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Bytes[D.ByteIndex(v5,v3)];
    D.Words[D.Check(Int64(v1)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    begin D.Step(1437); goto B1437 end;
  B1341:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(Int64(v1)+13)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1351;
    D.Enter(13,D.Frame^);
    Exit;
  B1351:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1353); goto B1353 end;
  B1353:
    D.Words[D.Global(2)] := 0;
    begin D.Step(1437); goto B1437 end;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(Int64(v1)+15)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1367;
    D.Enter(13,D.Frame^);
    Exit;
  B1367:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1369); goto B1369 end;
  B1369:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1395); goto B1395 end else begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1395); goto B1395 end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(v2);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Bytes[D.ByteIndex(v6,v4)];
    D.Words[D.Check(Int64(v1)+3)] := v7;
    begin D.Step(1437); goto B1437 end;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+3)] := 0;
    begin D.Step(1437); goto B1437 end;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1417); goto B1417 end else begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v3,v5,kdMod);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(1432); goto B1432 end;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1423); goto B1423 end;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    if v5=0 then D.Trap('division by zero');
    v6 := KronosDivide(v3,v5,kdMod);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1435;
    D.Enter(7,D.Frame^);
    Exit;
  B1435:
    begin D.Step(1293); goto B1293 end;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(1445); goto B1445 end else begin D.Step(1440); goto B1440 end;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 1445;
    D.Invoke(D.Target(1),4);
    Exit;
  B1445:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1446, B1453, B1455, B1461, B1464;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1446: goto B1446;
      1453: goto B1453;
      1455: goto B1455;
      1461: goto B1461;
      1464: goto B1464;
    else D.Trap('invalid continuation') end;
  B1446:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1453;
    D.Invoke(D.Target(1),5);
    Exit;
  B1453:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1461); goto B1461 end else begin D.Step(1455); goto B1455 end;
  B1455:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 133;
    D.ReturnFrame();
    Exit;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1464;
    D.Enter(26,D.Frame^);
    Exit;
  B1464:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1465, B1474, B1481, B1488, B1490;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1465: goto B1465;
      1474: goto B1474;
      1481: goto B1481;
      1488: goto B1488;
      1490: goto B1490;
    else D.Trap('invalid continuation') end;
  B1465:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1488); goto B1488 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1488); goto B1488 end else begin D.Step(1481); goto B1481 end;
  B1481:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ReturnFrame();
    Exit;
  B1488:
    PC := 1490;
    D.Enter(24,D.Frame^);
    Exit;
  B1490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1491, B1502, B1505, B1511, B1519, B1525, B1527, B1528, B1531;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1491: goto B1491;
      1502: goto B1502;
      1505: goto B1505;
      1511: goto B1511;
      1519: goto B1519;
      1525: goto B1525;
      1527: goto B1527;
      1528: goto B1528;
      1531: goto B1531;
    else D.Trap('invalid continuation') end;
  B1491:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 1502;
    D.Invoke(D.Target(1),5);
    Exit;
  B1502:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1511); goto B1511 end else begin D.Step(1505); goto B1505 end;
  B1505:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 133;
    D.ReturnFrame();
    Exit;
  B1511:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1519;
    D.Invoke(D.Target(1),7);
    Exit;
  B1519:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1528); goto B1528 end else begin D.Step(1525); goto B1525 end;
  B1525:
    PC := 1527;
    D.Enter(23,D.Frame^);
    Exit;
  B1527:
    D.ReturnFrame();
    Exit;
  B1528:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1531;
    D.Enter(26,D.Frame^);
    Exit;
  B1531:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1532;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1532: goto B1532;
    else D.Trap('invalid continuation') end;
  B1532:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1537;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1537: goto B1537;
    else D.Trap('invalid continuation') end;
  B1537:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1542;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1542: goto B1542;
    else D.Trap('invalid continuation') end;
  B1542:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1547;
  begin
    case PC of
      1547: goto B1547;
    else D.Trap('invalid continuation') end;
  B1547:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    108..108: Routine22;
    115..115: Routine23;
    122..122: Routine24;
    128..192: Routine1;
    201..266: Routine2;
    277..469: Routine20;
    472..542: Routine3;
    543..616: Routine4;
    617..635: Routine5;
    638..703: Routine21;
    706..739: Routine6;
    740..816: Routine25;
    817..848: Routine7;
    849..1142: Routine8;
    1145..1173: Routine9;
    1176..1183: Routine10;
    1186..1193: Routine12;
    1196..1203: Routine11;
    1206..1241: Routine13;
    1243..1445: Routine26;
    1446..1464: Routine14;
    1465..1490: Routine15;
    1491..1531: Routine16;
    1532..1532: Routine17;
    1537..1537: Routine18;
    1542..1542: Routine19;
    1547..1547: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
