unit ExAot304_link;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/link.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init304(var Image: TCodeModule);
procedure Run304(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init304(var Image: TCodeModule);
  const DataBytes: array[0..679] of Byte = (
    108,105,110,107,0,0,0,0,174,0,0,0,8,0,0,0,201,8,19,52,19,53,21,0,181,52,97,181,53,16,16,137,
    181,54,37,100,136,181,57,96,58,20,9,228,42,0,162,26,19,38,41,96,136,181,56,38,40,96,136,112,20,9,228,20,
    10,229,31,24,38,37,101,136,181,57,96,58,20,9,228,42,0,162,26,24,38,41,96,136,56,36,40,96,137,2,137,55,
    40,39,96,112,20,9,228,20,10,229,31,29,38,37,102,136,181,57,96,58,20,9,228,42,0,162,26,21,38,41,96,136,
    56,20,9,228,40,41,96,200,112,20,9,228,20,10,229,31,26,38,37,103,136,181,57,96,58,20,9,228,42,0,162,26,
    20,38,41,96,136,181,59,232,206,200,19,164,177,20,9,228,20,10,229,31,25,202,209,0,202,255,255,255,73,79,32,101,
    114,114,111,114,44,32,102,105,108,101,32,34,37,115,34,44,32,37,37,115,46,92,110,0,37,115,46,99,111,100,0,0,
    114,0,0,0,37,115,46,99,111,100,0,0,114,0,0,0,37,45,50,48,115,32,63,32,0,0,0,0,121,92,110,0,
    110,92,110,0,84,105,109,101,32,99,111,110,102,108,105,99,116,32,105,110,32,109,111,100,117,108,101,32,34,37,115,34,
    46,92,110,0,73,32,99,97,110,32,108,105,110,107,32,112,114,111,103,114,97,109,32,109,111,100,117,108,101,115,32,111,
    110,108,121,46,92,110,0,0,37,115,0,0,37,115,0,0,32,32,32,45,45,45,32,73,110,105,116,32,111,100,101,114,
    58,92,110,0,37,45,49,53,115,32,0,0,37,115,92,110,0,0,0,0,32,32,32,45,45,45,32,69,120,116,101,114,
    110,97,108,32,109,111,100,117,108,101,115,58,92,110,0,0,37,45,49,53,115,32,0,0,37,115,92,110,0,0,0,0,
    109,120,0,0,108,105,110,107,32,60,109,111,100,117,108,101,32,110,97,109,101,62,32,111,117,116,61,60,111,117,116,112,
    117,116,32,110,97,109,101,62,32,91,115,116,107,61,60,75,98,121,116,101,115,62,93,92,110,0,0,0,66,73,78,0,
    66,73,78,0,111,117,116,0,34,111,117,116,61,60,111,117,112,117,116,32,110,97,109,101,62,34,32,101,120,112,101,99,
    116,101,100,46,92,110,0,0,115,116,107,0,37,115,0,0,37,115,46,99,111,100,0,0,114,119,0,0,123,8,0,0,
    60,0,0,0,98,0,0,0,202,0,0,0,221,0,0,0,61,1,0,0,218,1,0,0,149,2,0,0,171,2,0,0,
    58,3,0,0,171,5,0,0,8,7,0,0,27,7,0,0,201,7,0,0,111,8,0,0,19,0,0,0,4,0,0,0,
    18,0,0,0,20,0,0,0,15,0,0,0,232,3,0,0,13,0,0,0,232,3,0,0,11,0,0,0,100,0,0,0,
    10,0,0,0,208,7,0,0,8,0,0,0,208,7,0,0,6,0,0,0,100,0,0,0,4,0,0,0,100,0,0,0,
    3,0,0,0,100,0,0,0);

  begin with Image do begin
    Name := 'link'; Path := Name+'.pas';
    Pool := 135; Procs := 15; Code := Procs;
    Multi := 10; Extra := 6424;
    Globals := 36; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 41;
    Imports[1].Target := 43;
    Imports[2].Target := 45;
    Imports[3].Target := 34;
    Imports[4].Target := 6;
    Imports[5].Target := 7;
    Imports[6].Target := 55;
    Imports[7].Target := 54;
    Imports[8].Target := 37;
    Imports[9].Target := 36;
  end end;

procedure Run304(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B60, B69, B70, B90, B97;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      60: goto B60;
      69: goto B69;
      70: goto B70;
      90: goto B90;
      97: goto B97;
    else D.Trap('invalid continuation') end;
  B60:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),8);
    if v3=0 then begin D.Step(70); goto B70 end else begin D.Step(69); goto B69 end;
  B69:
    D.ReturnFrame();
    Exit;
  B70:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+47;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(27);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 90;
    D.Invoke(D.Target(5),7);
    Exit;
  B90:
    D.Release(1);
    D.ResultWord(80);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B97:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B98, B139, B155, B161, B168, B176, B183, B187, B191, B196, B200;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      98: goto B98;
      139: goto B139;
      155: goto B155;
      161: goto B161;
      168: goto B168;
      176: goto B176;
      183: goto B183;
      187: goto B187;
      191: goto B191;
      196: goto B196;
      200: goto B200;
    else D.Trap('invalid continuation') end;
  B98:
    D.Reserve(6);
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
    v7 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v8 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Reserve(2);
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+1)] := v10;
    D.Words[D.Check(Int64(v9)+0)] := 79;
    v11 := D.Pool()+54;
    D.ResultWord(v11);
    D.ResultWord(6);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 139;
    D.Invoke(D.Target(7),4);
    Exit;
  B139:
    D.Release(3);
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+56;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 155;
    D.Invoke(D.Target(1),63);
    Exit;
  B155:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 161;
    D.Enter(1,D.Frame^);
    Exit;
  B161:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 168;
    D.Invoke(D.Target(1),18);
    Exit;
  B168:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v4);
    PC := 176;
    D.Invoke(D.Target(2),1);
    Exit;
  B176:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 183;
    D.Invoke(D.Target(1),18);
    Exit;
  B183:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 187;
    D.Invoke(D.Target(1),30);
    Exit;
  B187:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 191;
    D.Enter(1,D.Frame^);
    Exit;
  B191:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 196;
    D.Invoke(D.Target(1),3);
    Exit;
  B196:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 200;
    D.Enter(1,D.Frame^);
    Exit;
  B200:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B202, B215, B220;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      202: goto B202;
      215: goto B215;
      220: goto B220;
    else D.Trap('invalid continuation') end;
  B202:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+16);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 215;
    D.Invoke(D.Target(1),31);
    Exit;
  B215:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 220;
    D.Enter(1,D.Frame^);
    Exit;
  B220:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B221, B243, B258, B263, B272, B283, B296, B301, B310, B313, B316;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      221: goto B221;
      243: goto B243;
      258: goto B258;
      263: goto B263;
      272: goto B272;
      283: goto B283;
      296: goto B296;
      301: goto B301;
      310: goto B310;
      313: goto B313;
      316: goto B316;
    else D.Trap('invalid continuation') end;
  B221:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v8 := D.Words[D.Global(5)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(272); goto B272 end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Check(Int64(v3)+16);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(263); goto B263 end else begin D.Step(258); goto B258 end;
  B258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B263:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(243); goto B243 end else begin D.Step(272); goto B272 end;
  B272:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(310); goto B310 end else begin D.Step(283); goto B283 end;
  B283:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(301); goto B301 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B301:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(283); goto B283 end else begin D.Step(310); goto B310 end;
  B310:
    D.Trap('TRAP 72');
    Exit;
  B313:
    D.Trap('TRAP 70');
    Exit;
  B316:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B317, B349, B359, B363, B375, B390, B395, B397, B410, B429, B434, B436, B444, B449, B458, B473;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      317: goto B317;
      349: goto B349;
      359: goto B359;
      363: goto B363;
      375: goto B375;
      390: goto B390;
      395: goto B395;
      397: goto B397;
      410: goto B410;
      429: goto B429;
      434: goto B434;
      436: goto B436;
      444: goto B444;
      449: goto B449;
      458: goto B458;
      473: goto B473;
    else D.Trap('invalid continuation') end;
  B317:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+10)];
    v12 := LongInt(Int64(v11) + (v11));
    v13 := LongInt(Int64(v9) + (v12));
    D.Words[D.Check(D.Frame^+5)] := v13;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+8)];
    v16 := LongInt(Int64(v15) - (1));
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := Ord(v16 >= 1);
    if v17=0 then begin D.Step(473); goto B473 end else begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    PC := 359;
    D.Enter(4,D.Frame^);
    Exit;
  B359:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=0 then begin D.Step(397); goto B397 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>999) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v3);
    PC := 375;
    D.Invoke(D.Target(1),17);
    Exit;
  B375:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Global(14);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(17)];
    v8 := D.Check(D.Frame^+8);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 390;
    D.Invoke(D.Target(1),31);
    Exit;
  B390:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 395;
    D.Enter(1,D.Frame^);
    Exit;
  B395:
    begin D.Step(434); goto B434 end;
  B397:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>999) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v3);
    PC := 410;
    D.Invoke(D.Target(1),17);
    Exit;
  B410:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Global(16);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(17)];
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    if (v9<0) or (v9>99) then D.Trap('range');
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 429;
    D.Invoke(D.Target(1),31);
    Exit;
  B429:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 434;
    D.Enter(1,D.Frame^);
    Exit;
  B434:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(449); goto B449 end else begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(436); goto B436 end;
  B449:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 and (3);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(449); goto B449 end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(349); goto B349 end else begin D.Step(473); goto B473 end;
  B473:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B474, B492, B507, B512, B525, B540, B545, B567, B582, B621, B638, B646, B651, B660;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      474: goto B474;
      492: goto B492;
      507: goto B507;
      512: goto B512;
      525: goto B525;
      540: goto B540;
      545: goto B545;
      567: goto B567;
      582: goto B582;
      621: goto B621;
      638: goto B638;
      646: goto B646;
      651: goto B651;
      660: goto B660;
    else D.Trap('invalid continuation') end;
  B474:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(16)];
    if (v5<0) or (v5>999) then D.Trap('range');
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Global(17)];
    D.ResultWord(v6);
    PC := 492;
    D.Invoke(D.Target(1),17);
    Exit;
  B492:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Global(16);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(17)];
    v8 := D.Check(D.Frame^+5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 507;
    D.Invoke(D.Target(1),31);
    Exit;
  B507:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 512;
    D.Enter(1,D.Frame^);
    Exit;
  B512:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>999) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v3);
    PC := 525;
    D.Invoke(D.Target(1),17);
    Exit;
  B525:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Global(16);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(17)];
    v8 := D.Check(D.Frame^+4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 540;
    D.Invoke(D.Target(1),31);
    Exit;
  B540:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 545;
    D.Enter(1,D.Frame^);
    Exit;
  B545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(621); goto B621 end else begin D.Step(567); goto B567 end;
  B567:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    if (v2<0) or (v2>999) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(17)];
    D.ResultWord(v5);
    PC := 582;
    D.Invoke(D.Target(1),17);
    Exit;
  B582:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Argument();
    D.Words[D.Check(Int64(v8)+0)] := v7;
    v9 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Global(9)];
    if (v11<0) or (v11>999) then D.Trap('range');
    v12 := LongInt(Int64(v11) + (v11));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v13)+1)] := v15;
    v16 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Global(9);
    Inc(D.Words[D.Check(v17)],1);
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(D.Frame^+7)] := v19;
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := Ord(v19 > v20);
    if v21=0 then begin D.Step(567); goto B567 end else begin D.Step(621); goto B621 end;
  B621:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v6 >= 2);
    if v7=0 then begin D.Step(660); goto B660 end else begin D.Step(638); goto B638 end;
  B638:
    v1 := D.Words[D.Global(17)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 646;
    D.Invoke(D.Target(1),31);
    Exit;
  B646:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 651;
    D.Enter(1,D.Frame^);
    Exit;
  B651:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(638); goto B638 end else begin D.Step(660); goto B660 end;
  B660:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B661, B677, B682;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      661: goto B661;
      677: goto B677;
      682: goto B682;
    else D.Trap('invalid continuation') end;
  B661:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+16);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 677;
    D.Invoke(D.Target(1),31);
    Exit;
  B677:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 682;
    D.Enter(1,D.Frame^);
    Exit;
  B682:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B683, B704, B706, B731, B745, B750, B755, B757, B759, B771, B773, B778, B784, B788, B790, B800, B802, B808, B812, B814, B824;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      683: goto B683;
      704: goto B704;
      706: goto B706;
      731: goto B731;
      745: goto B745;
      750: goto B750;
      755: goto B755;
      757: goto B757;
      759: goto B759;
      771: goto B771;
      773: goto B773;
      778: goto B778;
      784: goto B784;
      788: goto B788;
      790: goto B790;
      800: goto B800;
      802: goto B802;
      808: goto B808;
      812: goto B812;
      814: goto B814;
      824: goto B824;
    else D.Trap('invalid continuation') end;
  B683:
    D.Reserve(6);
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
    v7 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.ResultWord(45);
    D.ResultWord(113);
    PC := 704;
    D.Invoke(D.Target(8),3);
    Exit;
  B704:
    v1 := D.Argument();
    if v1=0 then begin D.Step(759); goto B759 end else begin D.Step(706); goto B706 end;
  B706:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+57;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 731;
    D.Invoke(D.Target(7),4);
    Exit;
  B731:
    D.Release(3);
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Pool()+59;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 745;
    D.Invoke(D.Target(1),1);
    Exit;
  B745:
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(757); goto B757 end else begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 755;
    D.Invoke(D.Target(1),3);
    Exit;
  B755:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B757:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B759:
    v1 := D.Pool()+60;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 771;
    D.Invoke(D.Target(5),5);
    Exit;
  B771:
    D.Release(1);
    begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 778;
    D.Invoke(D.Target(6),1);
    Exit;
  B778:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(788); goto B788 end end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 89);
    D.ResultWord(v2);
    begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Argument();
    if v1=0 then begin D.Step(802); goto B802 end else begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Pool()+63;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 800;
    D.Invoke(D.Target(5),5);
    Exit;
  B800:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B802:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 110);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(812); goto B812 end end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 78);
    D.ResultWord(v2);
    begin D.Step(812); goto B812 end;
  B812:
    v1 := D.Argument();
    if v1=0 then begin D.Step(773); goto B773 end else begin D.Step(814); goto B814 end;
  B814:
    v1 := D.Pool()+64;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 824;
    D.Invoke(D.Target(5),5);
    Exit;
  B824:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B826, B859, B874, B875, B885, B897, B910, B911, B921, B924, B929, B943, B955, B961, B974, B979, B981, B988, B999, B1002, B1013, B1035, B1067, B1080, B1118, B1134, B1142, B1147, B1156, B1172, B1183, B1204, B1214, B1224, B1229, B1244, B1249, B1289, B1294, B1301, B1308, B1321, B1340, B1345, B1374, B1381, B1388, B1393, B1404, B1438;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      826: goto B826;
      859: goto B859;
      874: goto B874;
      875: goto B875;
      885: goto B885;
      897: goto B897;
      910: goto B910;
      911: goto B911;
      921: goto B921;
      924: goto B924;
      929: goto B929;
      943: goto B943;
      955: goto B955;
      961: goto B961;
      974: goto B974;
      979: goto B979;
      981: goto B981;
      988: goto B988;
      999: goto B999;
      1002: goto B1002;
      1013: goto B1013;
      1035: goto B1035;
      1067: goto B1067;
      1080: goto B1080;
      1118: goto B1118;
      1134: goto B1134;
      1142: goto B1142;
      1147: goto B1147;
      1156: goto B1156;
      1172: goto B1172;
      1183: goto B1183;
      1204: goto B1204;
      1214: goto B1214;
      1224: goto B1224;
      1229: goto B1229;
      1244: goto B1244;
      1249: goto B1249;
      1289: goto B1289;
      1294: goto B1294;
      1301: goto B1301;
      1308: goto B1308;
      1321: goto B1321;
      1340: goto B1340;
      1345: goto B1345;
      1374: goto B1374;
      1381: goto B1381;
      1388: goto B1388;
      1393: goto B1393;
      1404: goto B1404;
      1438: goto B1438;
    else D.Trap('invalid continuation') end;
  B826:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v8 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v8;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v9 := D.Words[D.Global(5)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+17)] := v10;
    v11 := Ord(v10 >= 0);
    if v11=0 then begin D.Step(885); goto B885 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Check(Int64(v3)+16);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(875); goto B875 end else begin D.Step(874); goto B874 end;
  B874:
    D.ReturnFrame();
    Exit;
  B875:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(859); goto B859 end else begin D.Step(885); goto B885 end;
  B885:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(921); goto B921 end else begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(911); goto B911 end else begin D.Step(910); goto B910 end;
  B910:
    D.ReturnFrame();
    Exit;
  B911:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(897); goto B897 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 924;
    D.Enter(8,D.Frame^);
    Exit;
  B924:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1404); goto B1404 end else begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Global(5);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    if (v4<0) or (v4>99) then D.Trap('range');
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 943;
    D.Enter(2,D.Frame^);
    Exit;
  B943:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    if v8=0 then begin D.Step(981); goto B981 end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1002); goto B1002 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Pool()+65;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 974;
    D.Invoke(D.Target(5),5);
    Exit;
  B974:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B979:
    begin D.Step(1002); goto B1002 end;
  B981:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1002); goto B1002 end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Pool()+73;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 999;
    D.Invoke(D.Target(5),5);
    Exit;
  B999:
    D.Finished^ := True;
    Exit;
  B1002:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>99) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v3);
    PC := 1013;
    D.Invoke(D.Target(1),17);
    Exit;
  B1013:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Words[D.Global(17)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(1) + (v8));
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Cardinal(v15) shl (2 and 31));
    D.ResultWord(v6);
    D.ResultWord(v16);
    D.ResultWord(1);
    PC := 1035;
    D.Invoke(D.Target(1),16);
    Exit;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.Check(D.Frame^+14)] := v12;
    v13 := D.Check(D.Frame^+15);
    v14 := D.Check(D.Frame^+16);
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    v18 := LongInt(Int64(v17) - (1));
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v18);
    D.ResultWord(84);
    PC := 1067;
    D.Invoke(D.Target(2),3);
    Exit;
  B1067:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1080); goto B1080 end;
  B1080:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*21);
    D.Words[D.Check(Int64(v4)+1)] := v8;
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v9 := D.Pool()+82;
    D.ResultWord(v9);
    D.ResultWord(2);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 1118;
    D.Invoke(D.Target(7),4);
    Exit;
  B1118:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*21);
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+20)] := v6;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1134); goto B1134 end;
  B1134:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1147); goto B1147 end else begin D.Step(1142); goto B1142 end;
  B1142:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1134); goto B1134 end;
  B1147:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := v2 and (3);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1147); goto B1147 end else begin D.Step(1156); goto B1156 end;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1080); goto B1080 end else begin D.Step(1172); goto B1172 end;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+17)] := 0;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1214); goto B1214 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*21);
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*21);
    v9 := D.Words[D.Check(Int64(v8)+20)];
    D.ResultWord(v4);
    D.ResultWord(79);
    D.ResultWord(v9);
    PC := 1204;
    D.Enter(9,D.Frame^);
    Exit;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1183); goto B1183 end else begin D.Step(1214); goto B1214 end;
  B1214:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(84);
    PC := 1224;
    D.Invoke(D.Target(2),3);
    Exit;
  B1224:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1229;
    D.Invoke(D.Target(1),17);
    Exit;
  B1229:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1244;
    D.Invoke(D.Target(1),16);
    Exit;
  B1244:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1249;
    D.Enter(1,D.Frame^);
    Exit;
  B1249:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Global(15)];
    v12 := D.Words[D.Global(16)];
    if (v12<0) or (v12>999) then D.Trap('range');
    v13 := D.Words[D.Global(4)];
    v14 := D.Words[D.Check(D.Frame^+11)];
    if (v14<0) or (v14>99) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    D.Words[D.Check(Int64(v11)+(v12))] := v15;
    v16 := D.Global(16);
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Global(17)];
    v18 := D.Check(D.Frame^+10);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(4);
    PC := 1289;
    D.Invoke(D.Target(1),31);
    Exit;
  B1289:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1294;
    D.Enter(1,D.Frame^);
    Exit;
  B1294:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 1301;
    D.Enter(3,D.Frame^);
    Exit;
  B1301:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 1308;
    D.Enter(5,D.Frame^);
    Exit;
  B1308:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>999) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v3);
    PC := 1321;
    D.Invoke(D.Target(1),17);
    Exit;
  B1321:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Global(16);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(17)];
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Check(D.Frame^+11)];
    if (v9<0) or (v9>99) then D.Trap('range');
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 1340;
    D.Invoke(D.Target(1),31);
    Exit;
  B1340:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1345;
    D.Enter(1,D.Frame^);
    Exit;
  B1345:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(D.Frame^+11)];
    if (v15<0) or (v15>99) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v14)+(v15))];
    v17 := LongInt(Int64(v16) + (1));
    D.ResultWord(v3);
    D.ResultWord(v13);
    D.ResultWord(v17);
    PC := 1374;
    D.Enter(6,D.Frame^);
    Exit;
  B1374:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 1381;
    D.Enter(7,D.Frame^);
    Exit;
  B1381:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1388;
    D.Invoke(D.Target(1),16);
    Exit;
  B1388:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1393;
    D.Enter(1,D.Frame^);
    Exit;
  B1393:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(7);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  B1404:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(12)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*20);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v6 := D.Pool()+83;
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 1438;
    D.Invoke(D.Target(7),4);
    Exit;
  B1438:
    D.Release(3);
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(12);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1451, B1466, B1477, B1498, B1505, B1517, B1521, B1533, B1535, B1561, B1566, B1577, B1582, B1592, B1597, B1602, B1613, B1618, B1627, B1632, B1637, B1648, B1653, B1662, B1667, B1672, B1683, B1688, B1697, B1702, B1707, B1716, B1721, B1730, B1735, B1743, B1748, B1756, B1761, B1769, B1774, B1782, B1787, B1794, B1799;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1451: goto B1451;
      1466: goto B1466;
      1477: goto B1477;
      1498: goto B1498;
      1505: goto B1505;
      1517: goto B1517;
      1521: goto B1521;
      1533: goto B1533;
      1535: goto B1535;
      1561: goto B1561;
      1566: goto B1566;
      1577: goto B1577;
      1582: goto B1582;
      1592: goto B1592;
      1597: goto B1597;
      1602: goto B1602;
      1613: goto B1613;
      1618: goto B1618;
      1627: goto B1627;
      1632: goto B1632;
      1637: goto B1637;
      1648: goto B1648;
      1653: goto B1653;
      1662: goto B1662;
      1667: goto B1667;
      1672: goto B1672;
      1683: goto B1683;
      1688: goto B1688;
      1697: goto B1697;
      1702: goto B1702;
      1707: goto B1707;
      1716: goto B1716;
      1721: goto B1721;
      1730: goto B1730;
      1735: goto B1735;
      1743: goto B1743;
      1748: goto B1748;
      1756: goto B1756;
      1761: goto B1761;
      1769: goto B1769;
      1774: goto B1774;
      1782: goto B1782;
      1787: goto B1787;
      1794: goto B1794;
      1799: goto B1799;
    else D.Trap('invalid continuation') end;
  B1451:
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Pool()+84;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1466;
    D.Invoke(D.Target(10),12);
    Exit;
  B1466:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1561); goto B1561 end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    v6 := D.Check(Int64(v5)+16);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := KronosDivide(v7,5,kdMod);
    v9 := Ord(v8 <> 4);
    if v9=0 then begin D.Step(1521); goto B1521 end else begin D.Step(1498); goto B1498 end;
  B1498:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1521); goto B1521 end else begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Pool()+89;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1517;
    D.Invoke(D.Target(10),12);
    Exit;
  B1517:
    D.Release(1);
    begin D.Step(1535); goto B1535 end;
  B1521:
    v1 := D.Pool()+91;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1533;
    D.Invoke(D.Target(10),12);
    Exit;
  B1533:
    D.Release(1);
    begin D.Step(1535); goto B1535 end;
  B1535:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v3)+(v6))];
    D.Words[D.Check(Int64(v1)+(v2))] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1566;
    D.Invoke(D.Target(1),17);
    Exit;
  B1566:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Global(16);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1577;
    D.Invoke(D.Target(1),31);
    Exit;
  B1577:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1582;
    D.Enter(1,D.Frame^);
    Exit;
  B1582:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(16)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1592;
    D.Invoke(D.Target(1),31);
    Exit;
  B1592:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1597;
    D.Enter(1,D.Frame^);
    Exit;
  B1597:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1602;
    D.Invoke(D.Target(1),17);
    Exit;
  B1602:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Global(14);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1613;
    D.Invoke(D.Target(1),31);
    Exit;
  B1613:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1618;
    D.Enter(1,D.Frame^);
    Exit;
  B1618:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(14)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1627;
    D.Invoke(D.Target(1),31);
    Exit;
  B1627:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1632;
    D.Enter(1,D.Frame^);
    Exit;
  B1632:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1637;
    D.Invoke(D.Target(1),17);
    Exit;
  B1637:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Global(9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1648;
    D.Invoke(D.Target(1),31);
    Exit;
  B1648:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1653;
    D.Enter(1,D.Frame^);
    Exit;
  B1653:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1662;
    D.Invoke(D.Target(1),31);
    Exit;
  B1662:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1667;
    D.Enter(1,D.Frame^);
    Exit;
  B1667:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1672;
    D.Invoke(D.Target(1),17);
    Exit;
  B1672:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(17)];
    v4 := D.Global(7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1683;
    D.Invoke(D.Target(1),31);
    Exit;
  B1683:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1688;
    D.Enter(1,D.Frame^);
    Exit;
  B1688:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1697;
    D.Invoke(D.Target(1),31);
    Exit;
  B1697:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1702;
    D.Enter(1,D.Frame^);
    Exit;
  B1702:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 1707;
    D.Invoke(D.Target(1),17);
    Exit;
  B1707:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(64);
    D.ResultWord(0);
    PC := 1716;
    D.Invoke(D.Target(1),16);
    Exit;
  B1716:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1721;
    D.Enter(1,D.Frame^);
    Exit;
  B1721:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    PC := 1730;
    D.Invoke(D.Target(1),31);
    Exit;
  B1730:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1735;
    D.Enter(1,D.Frame^);
    Exit;
  B1735:
    v1 := D.Words[D.Global(17)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1743;
    D.Invoke(D.Target(1),31);
    Exit;
  B1743:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1748;
    D.Enter(1,D.Frame^);
    Exit;
  B1748:
    v1 := D.Words[D.Global(17)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1756;
    D.Invoke(D.Target(1),31);
    Exit;
  B1756:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1761;
    D.Enter(1,D.Frame^);
    Exit;
  B1761:
    v1 := D.Words[D.Global(17)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1769;
    D.Invoke(D.Target(1),31);
    Exit;
  B1769:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1774;
    D.Enter(1,D.Frame^);
    Exit;
  B1774:
    v1 := D.Words[D.Global(17)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1782;
    D.Invoke(D.Target(1),31);
    Exit;
  B1782:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1787;
    D.Enter(1,D.Frame^);
    Exit;
  B1787:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1794;
    D.Invoke(D.Target(1),16);
    Exit;
  B1794:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1799;
    D.Enter(1,D.Frame^);
    Exit;
  B1799:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1800, B1813, B1818;
  var v1, v2: LongInt;
  begin
    case PC of
      1800: goto B1800;
      1813: goto B1813;
      1818: goto B1818;
    else D.Trap('invalid continuation') end;
  B1800:
    v1 := D.Words[D.Global(17)];
    v2 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(180);
    PC := 1813;
    D.Invoke(D.Target(1),31);
    Exit;
  B1813:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1818;
    D.Enter(1,D.Frame^);
    Exit;
  B1818:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1819, B1832, B1845, B1857, B1862, B1864, B1879, B1884, B1907, B1921, B1926, B1931, B1934, B1953, B1960, B1979, B1983, B1992;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1819: goto B1819;
      1832: goto B1832;
      1845: goto B1845;
      1857: goto B1857;
      1862: goto B1862;
      1864: goto B1864;
      1879: goto B1879;
      1884: goto B1884;
      1907: goto B1907;
      1921: goto B1921;
      1926: goto B1926;
      1931: goto B1931;
      1934: goto B1934;
      1953: goto B1953;
      1960: goto B1960;
      1979: goto B1979;
      1983: goto B1983;
      1992: goto B1992;
    else D.Trap('invalid continuation') end;
  B1819:
    D.Reserve(4);
    v1 := D.Pool()+93;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1832;
    D.Invoke(D.Target(10),12);
    Exit;
  B1832:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1992); goto B1992 end else begin D.Step(1845); goto B1845 end;
  B1845:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1857;
    D.Invoke(D.Target(1),31);
    Exit;
  B1857:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1862;
    D.Enter(1,D.Frame^);
    Exit;
  B1862:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1864); goto B1864 end;
  B1864:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>79) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    if v5=0 then begin D.Step(1884); goto B1884 end else begin D.Step(1879); goto B1879 end;
  B1879:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1864); goto B1864 end;
  B1884:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    v5 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and (3);
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(1884); goto B1884 end else begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*20);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1921;
    D.Invoke(D.Target(1),31);
    Exit;
  B1921:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1926;
    D.Enter(1,D.Frame^);
    Exit;
  B1926:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(1960); goto B1960 end else begin D.Step(1931); goto B1931 end;
  B1931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1960); goto B1960 end else begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.Pool()+100;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*20);
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1953;
    D.Invoke(D.Target(10),12);
    Exit;
  B1953:
    D.Release(1);
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1983); goto B1983 end;
  B1960:
    v1 := D.Pool()+102;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*20);
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1979;
    D.Invoke(D.Target(10),12);
    Exit;
  B1979:
    D.Release(1);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1983); goto B1983 end;
  B1983:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1845); goto B1845 end else begin D.Step(1992); goto B1992 end;
  B1992:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1993, B2012, B2034, B2044, B2057, B2120, B2128, B2133, B2141, B2146, B2153, B2158;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1993: goto B1993;
      2012: goto B2012;
      2034: goto B2034;
      2044: goto B2044;
      2057: goto B2057;
      2120: goto B2120;
      2128: goto B2128;
      2133: goto B2133;
      2141: goto B2141;
      2146: goto B2146;
      2153: goto B2153;
      2158: goto B2158;
    else D.Trap('invalid continuation') end;
  B1993:
    D.Reserve(5);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2034); goto B2034 end else begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>999) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    Inc(D.Words[D.Check(v1)],v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2012); goto B2012 end else begin D.Step(2034); goto B2034 end;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 258;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2044;
    D.Invoke(D.Target(9),1);
    Exit;
  B2044:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Global(17)];
    D.ResultWord(v7);
    PC := 2057;
    D.Invoke(D.Target(1),17);
    Exit;
  B2057:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v3) - (16));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+3)] := v4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+4)] := 45;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(20)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(Int64(v7)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+6)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Global(12)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := LongInt(Int64(v14) + (2));
    D.Words[D.Check(Int64(v12)+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Global(12)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(Int64(v16)+8)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+9)] := 2;
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v20)+10)] := 0;
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+11)] := 0;
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := LongInt(Int64(v22) + (12));
    v24 := D.Pool()+104;
    v25 := D.Words[D.Check(Int64(v24)+0)];
    D.Words[D.Check(Int64(v23)+0)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v26)+13)] := 0;
    v27 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v27)+14)] := 0;
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v28)+15)] := 0;
    v29 := D.Words[D.Global(17)];
    D.ResultWord(v29);
    PC := 2120;
    D.Invoke(D.Target(1),17);
    Exit;
  B2120:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2128;
    D.Invoke(D.Target(1),16);
    Exit;
  B2128:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2133;
    D.Enter(1,D.Frame^);
    Exit;
  B2133:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 2141;
    D.Invoke(D.Target(1),31);
    Exit;
  B2141:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2146;
    D.Enter(1,D.Frame^);
    Exit;
  B2146:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2153;
    D.Invoke(D.Target(1),16);
    Exit;
  B2153:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2158;
    D.Enter(1,D.Frame^);
    Exit;
  B2158:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2159, B2170;
  var v1, v2: LongInt;
  begin
    case PC of
      2159: goto B2159;
      2170: goto B2170;
    else D.Trap('invalid continuation') end;
  B2159:
    v1 := D.Pool()+105;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2170;
    D.Invoke(D.Target(5),5);
    Exit;
  B2170:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2171, B2188, B2189, B2192, B2214, B2219, B2228, B2231, B2242, B2245, B2254, B2257, B2264, B2270, B2298, B2334, B2351, B2358, B2367, B2372, B2380, B2393, B2411, B2423, B2424, B2425, B2426, B2427, B2432, B2437;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2171: goto B2171;
      2188: goto B2188;
      2189: goto B2189;
      2192: goto B2192;
      2214: goto B2214;
      2219: goto B2219;
      2228: goto B2228;
      2231: goto B2231;
      2242: goto B2242;
      2245: goto B2245;
      2254: goto B2254;
      2257: goto B2257;
      2264: goto B2264;
      2270: goto B2270;
      2298: goto B2298;
      2334: goto B2334;
      2351: goto B2351;
      2358: goto B2358;
      2367: goto B2367;
      2372: goto B2372;
      2380: goto B2380;
      2393: goto B2393;
      2411: goto B2411;
      2423: goto B2423;
      2424: goto B2424;
      2425: goto B2425;
      2426: goto B2426;
      2427: goto B2427;
      2432: goto B2432;
      2437: goto B2437;
    else D.Trap('invalid continuation') end;
  B2171:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(22)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(23)] := v1;
    v2 := D.ExternalWord(D.Target(8),3);
    if v2=0 then begin D.Step(2192); goto B2192 end else begin D.Step(2188); goto B2188 end;
  B2188:
    PC := 2189;
    D.Enter(14,D.Frame^);
    Exit;
  B2189:
    D.Finished^ := True;
    Exit;
  B2192:
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(7)] := 0;
    v1 := D.Global(2);
    v2 := D.Pool()+119;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2214;
    D.Invoke(D.Target(1),62);
    Exit;
  B2214:
    v1 := D.Pool()+120;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2219;
    D.Enter(1,D.Frame^);
    Exit;
  B2219:
    v1 := D.Pool()+121;
    v2 := D.Global(22);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2228;
    D.Invoke(D.Target(8),4);
    Exit;
  B2228:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2245); goto B2245 end else begin D.Step(2231); goto B2231 end;
  B2231:
    v1 := D.Pool()+122;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2242;
    D.Invoke(D.Target(5),5);
    Exit;
  B2242:
    D.Finished^ := True;
    Exit;
  B2245:
    v1 := D.Pool()+130;
    v2 := D.Global(20);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 2254;
    D.Invoke(D.Target(8),5);
    Exit;
  B2254:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2264); goto B2264 end else begin D.Step(2257); goto B2257 end;
  B2257:
    D.Words[D.Global(20)] := 2000;
    begin D.Step(2270); goto B2270 end;
  B2264:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Cardinal(v1) shl (8 and 31));
    D.Words[D.Global(20)] := v2;
    begin D.Step(2270); goto B2270 end;
  B2270:
    v1 := D.Reserve(1);
    D.Words[D.Global(24)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+131;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Global(24)];
    v6 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2298;
    D.Invoke(D.Target(7),4);
    Exit;
  B2298:
    D.Release(3);
    v1 := D.Words[D.Global(19)];
    D.Bytes[D.ByteIndex(v1,15)] := Byte(0);
    v2 := D.Reserve(1);
    D.Words[D.Global(24)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 79;
    v5 := D.Pool()+132;
    D.ResultWord(v5);
    D.ResultWord(6);
    D.SaveValues();
    v6 := D.Words[D.Global(24)];
    v7 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 2334;
    D.Invoke(D.Target(7),4);
    Exit;
  B2334:
    D.Release(3);
    v1 := D.Global(17);
    D.Store(v1);
    v2 := D.Words[D.Global(18)];
    v3 := D.Pool()+134;
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 2351;
    D.Invoke(D.Target(1),2);
    Exit;
  B2351:
    D.Release(1);
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2358;
    D.Enter(1,D.Frame^);
    Exit;
  B2358:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4096);
    PC := 2367;
    D.Invoke(D.Target(1),28);
    Exit;
  B2367:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2372;
    D.Enter(1,D.Frame^);
    Exit;
  B2372:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(96);
    D.ResultWord(0);
    PC := 2380;
    D.Invoke(D.Target(1),16);
    Exit;
  B2380:
    D.Words[D.Global(21)] := 0;
    v1 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Global(24)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2423); goto B2423 end else begin D.Step(2393); goto B2393 end;
  B2393:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.Words[D.Global(21)];
    v3 := D.ExternalWord(D.Target(8),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 2411;
    D.Enter(9,D.Frame^);
    Exit;
  B2411:
    v1 := D.Words[D.Global(21)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(21)] := v2;
    v3 := D.Words[D.Global(24)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2393); goto B2393 end else begin D.Step(2423); goto B2423 end;
  B2423:
    PC := 2424;
    D.Enter(10,D.Frame^);
    Exit;
  B2424:
    PC := 2425;
    D.Enter(13,D.Frame^);
    Exit;
  B2425:
    PC := 2426;
    D.Enter(11,D.Frame^);
    Exit;
  B2426:
    PC := 2427;
    D.Enter(12,D.Frame^);
    Exit;
  B2427:
    v1 := D.Global(17);
    D.ResultWord(v1);
    PC := 2432;
    D.Invoke(D.Target(1),3);
    Exit;
  B2432:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2437;
    D.Enter(1,D.Frame^);
    Exit;
  B2437:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..97: Routine1;
    98..200: Routine2;
    202..220: Routine3;
    221..316: Routine4;
    317..473: Routine5;
    474..660: Routine6;
    661..682: Routine7;
    683..824: Routine8;
    826..1438: Routine9;
    1451..1799: Routine10;
    1800..1818: Routine11;
    1819..1992: Routine12;
    1993..2158: Routine13;
    2159..2170: Routine14;
    2171..2437: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
