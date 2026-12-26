unit ExAot168_link;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/link.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init168(var Image: TCodeModule);
procedure Run168(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init168(var Image: TCodeModule);
  const DataBytes: array[0..639] of Byte = (
    108,105,110,107,0,0,0,0,174,0,0,0,8,0,0,0,201,8,19,52,19,53,21,0,181,52,97,181,53,16,16,137,
    181,54,37,100,136,181,57,96,58,20,9,228,42,0,162,26,19,38,41,96,136,181,56,38,40,96,136,112,20,9,228,20,
    10,229,31,24,38,37,101,136,181,57,96,58,20,9,228,42,0,162,26,24,38,41,96,136,56,36,40,96,137,2,137,55,
    40,39,96,112,20,9,228,20,10,229,31,29,38,37,102,136,181,57,96,58,20,9,228,42,0,162,26,21,38,41,96,136,
    56,20,9,228,40,41,96,200,112,20,9,228,20,10,229,31,26,38,37,103,136,181,57,96,58,20,9,228,42,0,162,26,
    20,38,41,96,136,181,59,232,206,200,19,164,177,20,9,228,20,10,229,31,25,202,209,0,202,255,255,255,73,79,32,101,
    114,114,111,114,44,32,102,105,108,101,32,34,37,115,34,44,32,37,37,115,46,92,110,0,37,115,46,99,111,100,0,0,
    114,0,0,0,37,99,92,110,0,0,0,0,37,99,92,110,0,0,0,0,37,99,92,110,0,0,0,0,37,115,46,99,
    111,100,0,0,114,0,0,0,37,115,92,110,0,0,0,0,37,45,50,48,115,32,63,32,0,0,0,0,84,105,109,101,
    32,99,111,110,102,108,105,99,116,32,105,110,32,109,111,100,117,108,101,32,34,37,115,34,46,92,110,0,73,32,99,97,
    110,32,108,105,110,107,32,112,114,111,103,114,97,109,32,109,111,100,117,108,101,115,32,111,110,108,121,46,92,110,0,0,
    37,115,0,0,37,115,0,0,105,110,105,116,105,97,108,105,122,97,116,105,111,110,32,111,100,101,114,58,92,110,0,0,
    37,115,92,110,0,0,0,0,109,120,0,0,108,105,110,107,32,91,45,97,105,113,93,32,60,112,114,111,103,114,97,109,
    95,110,97,109,101,62,32,60,114,111,111,116,95,109,111,100,117,108,101,95,110,97,109,101,62,92,110,0,66,73,78,0,
    66,73,78,0,46,99,111,100,0,0,0,0,114,119,0,0,34,37,115,34,32,37,100,75,44,37,48,51,100,32,98,121,
    116,101,115,92,110,0,0,0,237,8,0,0,64,0,0,0,103,0,0,0,217,0,0,0,236,0,0,0,76,1,0,0,
    234,1,0,0,167,2,0,0,189,2,0,0,17,3,0,0,31,6,0,0,113,7,0,0,132,7,0,0,236,7,0,0,
    147,8,0,0,159,8,0,0,26,0,0,0,64,0,0,0,20,0,0,0,4,0,0,0,19,0,0,0,20,0,0,0,
    16,0,0,0,232,3,0,0,14,0,0,0,232,3,0,0,12,0,0,0,100,0,0,0,11,0,0,0,208,7,0,0,
    9,0,0,0,208,7,0,0,7,0,0,0,100,0,0,0,5,0,0,0,100,0,0,0,4,0,0,0,100,0,0,0);

  begin with Image do begin
    Name := 'link'; Path := Name+'.pas';
    Pool := 122; Procs := 16; Code := Procs;
    Multi := 11; Extra := 6488;
    Globals := 37; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 43;
    Imports[1].Target := 45;
    Imports[2].Target := 34;
    Imports[3].Target := 6;
    Imports[4].Target := 7;
    Imports[5].Target := 55;
    Imports[6].Target := 54;
    Imports[7].Target := 37;
    Imports[8].Target := 36;
  end end;

procedure Run168(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B64, B73, B74, B94, B102;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      64: goto B64;
      73: goto B73;
      74: goto B74;
      94: goto B94;
      102: goto B102;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(1),8);
    if v3=0 then begin D.Step(74); goto B74 end else begin D.Step(73); goto B73 end;
  B73:
    D.ReturnFrame();
    Exit;
  B74:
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
    PC := 94;
    D.Invoke(D.Target(5),7);
    Exit;
  B94:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B102:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B103, B144, B160, B166, B173, B181, B188, B192, B196, B201, B205;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      103: goto B103;
      144: goto B144;
      160: goto B160;
      166: goto B166;
      173: goto B173;
      181: goto B181;
      188: goto B188;
      192: goto B192;
      196: goto B196;
      201: goto B201;
      205: goto B205;
    else D.Trap('invalid continuation') end;
  B103:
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
    PC := 144;
    D.Invoke(D.Target(7),4);
    Exit;
  B144:
    D.Release(3);
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Pool()+56;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 160;
    D.Invoke(D.Target(1),63);
    Exit;
  B160:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 166;
    D.Enter(1,D.Frame^);
    Exit;
  B166:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 173;
    D.Invoke(D.Target(1),18);
    Exit;
  B173:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v4);
    PC := 181;
    D.Invoke(D.Target(2),1);
    Exit;
  B181:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 188;
    D.Invoke(D.Target(1),18);
    Exit;
  B188:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 192;
    D.Invoke(D.Target(1),30);
    Exit;
  B192:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 196;
    D.Enter(1,D.Frame^);
    Exit;
  B196:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 201;
    D.Invoke(D.Target(1),3);
    Exit;
  B201:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 205;
    D.Enter(1,D.Frame^);
    Exit;
  B205:
    v1 := D.Global(21);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Global(22);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    Inc(D.Words[D.Check(v4)],v6);
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B217, B230, B235;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      217: goto B217;
      230: goto B230;
      235: goto B235;
    else D.Trap('invalid continuation') end;
  B217:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v3)+16);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 230;
    D.Invoke(D.Target(1),31);
    Exit;
  B230:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 235;
    D.Enter(1,D.Frame^);
    Exit;
  B235:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B236, B258, B273, B278, B287, B298, B311, B316, B325, B328, B331;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      236: goto B236;
      258: goto B258;
      273: goto B273;
      278: goto B278;
      287: goto B287;
      298: goto B298;
      311: goto B311;
      316: goto B316;
      325: goto B325;
      328: goto B328;
      331: goto B331;
    else D.Trap('invalid continuation') end;
  B236:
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
    v8 := D.Words[D.Global(6)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(287); goto B287 end else begin D.Step(258); goto B258 end;
  B258:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Check(Int64(v3)+16);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(278); goto B278 end else begin D.Step(273); goto B273 end;
  B273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B278:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(258); goto B258 end else begin D.Step(287); goto B287 end;
  B287:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(325); goto B325 end else begin D.Step(298); goto B298 end;
  B298:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(316); goto B316 end else begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B316:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(298); goto B298 end else begin D.Step(325); goto B325 end;
  B325:
    D.Trap('TRAP 72');
    Exit;
  B328:
    D.Trap('TRAP 70');
    Exit;
  B331:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B332, B364, B374, B378, B390, B405, B410, B412, B426, B445, B450, B452, B460, B465, B474, B489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      332: goto B332;
      364: goto B364;
      374: goto B374;
      378: goto B378;
      390: goto B390;
      405: goto B405;
      410: goto B410;
      412: goto B412;
      426: goto B426;
      445: goto B445;
      450: goto B450;
      452: goto B452;
      460: goto B460;
      465: goto B465;
      474: goto B474;
      489: goto B489;
    else D.Trap('invalid continuation') end;
  B332:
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
    if v17=0 then begin D.Step(489); goto B489 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+9);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    PC := 374;
    D.Enter(4,D.Frame^);
    Exit;
  B374:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    if v2=0 then begin D.Step(412); goto B412 end else begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    if (v2<0) or (v2>999) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(18)];
    D.ResultWord(v3);
    PC := 390;
    D.Invoke(D.Target(1),17);
    Exit;
  B390:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Global(15);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(18)];
    v8 := D.Check(D.Frame^+8);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 405;
    D.Invoke(D.Target(1),31);
    Exit;
  B405:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 410;
    D.Enter(1,D.Frame^);
    Exit;
  B410:
    begin D.Step(450); goto B450 end;
  B412:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    if (v2<0) or (v2>999) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(18)];
    D.ResultWord(v3);
    PC := 426;
    D.Invoke(D.Target(1),17);
    Exit;
  B426:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Global(17);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(18)];
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    if (v9<0) or (v9>99) then D.Trap('range');
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 445;
    D.Invoke(D.Target(1),31);
    Exit;
  B445:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 450;
    D.Enter(1,D.Frame^);
    Exit;
  B450:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(465); goto B465 end else begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(452); goto B452 end;
  B465:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 and (3);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(465); goto B465 end else begin D.Step(474); goto B474 end;
  B474:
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
    if v8=0 then begin D.Step(364); goto B364 end else begin D.Step(489); goto B489 end;
  B489:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B490, B509, B524, B529, B543, B558, B563, B585, B600, B639, B656, B664, B669, B678;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      490: goto B490;
      509: goto B509;
      524: goto B524;
      529: goto B529;
      543: goto B543;
      558: goto B558;
      563: goto B563;
      585: goto B585;
      600: goto B600;
      639: goto B639;
      656: goto B656;
      664: goto B664;
      669: goto B669;
      678: goto B678;
    else D.Trap('invalid continuation') end;
  B490:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Global(17)];
    if (v5<0) or (v5>999) then D.Trap('range');
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Global(18)];
    D.ResultWord(v6);
    PC := 509;
    D.Invoke(D.Target(1),17);
    Exit;
  B509:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Global(17);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(18)];
    v8 := D.Check(D.Frame^+5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 524;
    D.Invoke(D.Target(1),31);
    Exit;
  B524:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 529;
    D.Enter(1,D.Frame^);
    Exit;
  B529:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    if (v2<0) or (v2>999) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(18)];
    D.ResultWord(v3);
    PC := 543;
    D.Invoke(D.Target(1),17);
    Exit;
  B543:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Global(17);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(18)];
    v8 := D.Check(D.Frame^+4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 558;
    D.Invoke(D.Target(1),31);
    Exit;
  B558:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 563;
    D.Enter(1,D.Frame^);
    Exit;
  B563:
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
    if v12=0 then begin D.Step(639); goto B639 end else begin D.Step(585); goto B585 end;
  B585:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    if (v2<0) or (v2>999) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(18)];
    D.ResultWord(v5);
    PC := 600;
    D.Invoke(D.Target(1),17);
    Exit;
  B600:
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
    v10 := D.Words[D.Global(9)];
    v11 := D.Words[D.Global(10)];
    if (v11<0) or (v11>999) then D.Trap('range');
    v12 := LongInt(Int64(v11) + (v11));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v13)+1)] := v15;
    v16 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Global(10);
    Inc(D.Words[D.Check(v17)],1);
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(D.Frame^+7)] := v19;
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := Ord(v19 > v20);
    if v21=0 then begin D.Step(585); goto B585 end else begin D.Step(639); goto B639 end;
  B639:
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
    if v7=0 then begin D.Step(678); goto B678 end else begin D.Step(656); goto B656 end;
  B656:
    v1 := D.Words[D.Global(18)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 664;
    D.Invoke(D.Target(1),31);
    Exit;
  B664:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 669;
    D.Enter(1,D.Frame^);
    Exit;
  B669:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(656); goto B656 end else begin D.Step(678); goto B678 end;
  B678:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B679, B695, B700;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      679: goto B679;
      695: goto B695;
      700: goto B700;
    else D.Trap('invalid continuation') end;
  B679:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(18)];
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
    PC := 695;
    D.Invoke(D.Target(1),31);
    Exit;
  B695:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 700;
    D.Enter(1,D.Frame^);
    Exit;
  B700:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B701, B703, B708, B717, B729, B733, B742, B754, B758, B767, B779;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      701: goto B701;
      703: goto B703;
      708: goto B708;
      717: goto B717;
      729: goto B729;
      733: goto B733;
      742: goto B742;
      754: goto B754;
      758: goto B758;
      767: goto B767;
      779: goto B779;
    else D.Trap('invalid continuation') end;
  B701:
    D.Reserve(1);
    begin D.Step(703); goto B703 end;
  B703:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 708;
    D.Invoke(D.Target(6),1);
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 89);
    if v3=0 then begin D.Step(733); goto B733 end else begin D.Step(717); goto B717 end;
  B717:
    v1 := D.Pool()+57;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 729;
    D.Invoke(D.Target(5),5);
    Exit;
  B729:
    D.Release(1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 78);
    if v3=0 then begin D.Step(758); goto B758 end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Pool()+59;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 754;
    D.Invoke(D.Target(5),5);
    Exit;
  B754:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B758:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 65);
    if v3=0 then begin D.Step(703); goto B703 end else begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Pool()+61;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 779;
    D.Invoke(D.Target(5),5);
    Exit;
  B779:
    D.Release(1);
    D.Words[D.Global(2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B785, B830, B845, B846, B856, B868, B881, B882, B892, B919, B935, B942, B951, B956, B963, B967, B974, B976, B978, B980, B992, B998, B1010, B1013, B1016, B1018, B1022, B1035, B1051, B1057, B1070, B1075, B1077, B1084, B1095, B1098, B1110, B1132, B1164, B1177, B1216, B1233, B1241, B1246, B1255, B1271, B1282, B1305, B1315, B1325, B1330, B1347, B1352, B1395, B1400, B1408, B1416, B1430, B1450, B1455, B1487, B1495, B1503, B1508, B1520, B1554;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      785: goto B785;
      830: goto B830;
      845: goto B845;
      846: goto B846;
      856: goto B856;
      868: goto B868;
      881: goto B881;
      882: goto B882;
      892: goto B892;
      919: goto B919;
      935: goto B935;
      942: goto B942;
      951: goto B951;
      956: goto B956;
      963: goto B963;
      967: goto B967;
      974: goto B974;
      976: goto B976;
      978: goto B978;
      980: goto B980;
      992: goto B992;
      998: goto B998;
      1010: goto B1010;
      1013: goto B1013;
      1016: goto B1016;
      1018: goto B1018;
      1022: goto B1022;
      1035: goto B1035;
      1051: goto B1051;
      1057: goto B1057;
      1070: goto B1070;
      1075: goto B1075;
      1077: goto B1077;
      1084: goto B1084;
      1095: goto B1095;
      1098: goto B1098;
      1110: goto B1110;
      1132: goto B1132;
      1164: goto B1164;
      1177: goto B1177;
      1216: goto B1216;
      1233: goto B1233;
      1241: goto B1241;
      1246: goto B1246;
      1255: goto B1255;
      1271: goto B1271;
      1282: goto B1282;
      1305: goto B1305;
      1315: goto B1315;
      1325: goto B1325;
      1330: goto B1330;
      1347: goto B1347;
      1352: goto B1352;
      1395: goto B1395;
      1400: goto B1400;
      1408: goto B1408;
      1416: goto B1416;
      1430: goto B1430;
      1450: goto B1450;
      1455: goto B1455;
      1487: goto B1487;
      1495: goto B1495;
      1503: goto B1503;
      1508: goto B1508;
      1520: goto B1520;
      1554: goto B1554;
    else D.Trap('invalid continuation') end;
  B785:
    D.Reserve(19);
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
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v8 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+14)] := v8;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v9 := -(1);
    D.Words[D.Check(D.Frame^+17)] := v9;
    v10 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+20)] := v10;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v11 := D.Words[D.Global(6)];
    v12 := LongInt(Int64(v11) - (1));
    D.Words[D.Check(D.Frame^+21)] := v12;
    v13 := Ord(v12 >= 0);
    if v13=0 then begin D.Step(856); goto B856 end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Check(Int64(v3)+16);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(846); goto B846 end else begin D.Step(845); goto B845 end;
  B845:
    D.ReturnFrame();
    Exit;
  B846:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(830); goto B830 end else begin D.Step(856); goto B856 end;
  B856:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(892); goto B892 end else begin D.Step(868); goto B868 end;
  B868:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(882); goto B882 end else begin D.Step(881); goto B881 end;
  B881:
    D.ReturnFrame();
    Exit;
  B882:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(868); goto B868 end else begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+63;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+21)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 919;
    D.Invoke(D.Target(7),4);
    Exit;
  B919:
    D.Release(3);
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Pool()+65;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 935;
    D.Invoke(D.Target(1),63);
    Exit;
  B935:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(1016); goto B1016 end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(64);
    PC := 951;
    D.Invoke(D.Target(1),34);
    Exit;
  B951:
    v1 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    PC := 956;
    D.Invoke(D.Target(1),3);
    Exit;
  B956:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=0 then begin D.Step(967); goto B967 end else begin D.Step(963); goto B963 end;
  B963:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1018); goto B1018 end;
  B967:
    D.ResultWord(45);
    D.ResultWord(113);
    PC := 974;
    D.Invoke(D.Target(8),3);
    Exit;
  B974:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(978); goto B978 end end else begin D.Step(976); goto B976 end;
  B976:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(978); goto B978 end;
  B978:
    v1 := D.Argument();
    if v1=0 then begin D.Step(998); goto B998 end else begin D.Step(980); goto B980 end;
  B980:
    v1 := D.Pool()+66;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 992;
    D.Invoke(D.Target(5),5);
    Exit;
  B992:
    D.Release(1);
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(1018); goto B1018 end;
  B998:
    v1 := D.Pool()+68;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1010;
    D.Invoke(D.Target(5),5);
    Exit;
  B1010:
    D.Release(1);
    PC := 1013;
    D.Enter(8,D.Frame^);
    Exit;
  B1013:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1018); goto B1018 end;
  B1016:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1520); goto B1520 end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    if (v3<0) or (v3>99) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1035;
    D.Enter(2,D.Frame^);
    Exit;
  B1035:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    if (v6<0) or (v6>99) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Global(6);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+4)];
    if v9=0 then begin D.Step(1077); goto B1077 end else begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Pool()+71;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1070;
    D.Invoke(D.Target(5),5);
    Exit;
  B1070:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B1075:
    begin D.Step(1098); goto B1098 end;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1084); goto B1084 end;
  B1084:
    v1 := D.Pool()+79;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1095;
    D.Invoke(D.Target(5),5);
    Exit;
  B1095:
    D.Finished^ := True;
    Exit;
  B1098:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>99) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(18)];
    D.ResultWord(v3);
    PC := 1110;
    D.Invoke(D.Target(1),17);
    Exit;
  B1110:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Words[D.Global(18)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(1) + (v8));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+7)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Cardinal(v15) shl (2 and 31));
    D.ResultWord(v6);
    D.ResultWord(v16);
    D.ResultWord(1);
    PC := 1132;
    D.Invoke(D.Target(1),16);
    Exit;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v8) + (v11));
    D.Words[D.Check(D.Frame^+15)] := v12;
    v13 := D.Check(D.Frame^+16);
    v14 := D.Check(D.Frame^+17);
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    v18 := LongInt(Int64(v17) - (1));
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v18);
    D.ResultWord(84);
    PC := 1164;
    D.Invoke(D.Target(2),3);
    Exit;
  B1164:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(D.Frame^+21)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1271); goto B1271 end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*21);
    D.Words[D.Check(Int64(v4)+1)] := v8;
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v9 := D.Pool()+88;
    D.ResultWord(v9);
    D.ResultWord(2);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+22)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    D.RestoreValues(v10);
    D.ResultWord(0);
    PC := 1216;
    D.Invoke(D.Target(7),4);
    Exit;
  B1216:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*21);
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+20)] := v6;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1246); goto B1246 end else begin D.Step(1241); goto B1241 end;
  B1241:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1233); goto B1233 end;
  B1246:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := v2 and (3);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1246); goto B1246 end else begin D.Step(1255); goto B1255 end;
  B1255:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+21)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1271); goto B1271 end;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+21)] := 0;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1315); goto B1315 end else begin D.Step(1282); goto B1282 end;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*21);
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*21);
    v9 := D.Words[D.Check(Int64(v8)+20)];
    D.ResultWord(v4);
    D.ResultWord(79);
    D.ResultWord(v9);
    PC := 1305;
    D.Enter(9,D.Frame^);
    Exit;
  B1305:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1315); goto B1315 end;
  B1315:
    v1 := D.Check(D.Frame^+16);
    v2 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(84);
    PC := 1325;
    D.Invoke(D.Target(2),3);
    Exit;
  B1325:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 1330;
    D.Invoke(D.Target(1),17);
    Exit;
  B1330:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1347;
    D.Invoke(D.Target(1),16);
    Exit;
  B1347:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1352;
    D.Enter(1,D.Frame^);
    Exit;
  B1352:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Global(16)];
    v12 := D.Words[D.Global(17)];
    if (v12<0) or (v12>999) then D.Trap('range');
    v13 := D.Words[D.Global(5)];
    v14 := D.Words[D.Check(D.Frame^+18)];
    if (v14<0) or (v14>99) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    D.Words[D.Check(Int64(v11)+(v12))] := v15;
    v16 := D.Global(17);
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Global(18)];
    v18 := D.Check(D.Frame^+10);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(4);
    PC := 1395;
    D.Invoke(D.Target(1),31);
    Exit;
  B1395:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1400;
    D.Enter(1,D.Frame^);
    Exit;
  B1400:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 1408;
    D.Enter(3,D.Frame^);
    Exit;
  B1408:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 1416;
    D.Enter(5,D.Frame^);
    Exit;
  B1416:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    if (v2<0) or (v2>999) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Global(18)];
    D.ResultWord(v3);
    PC := 1430;
    D.Invoke(D.Target(1),17);
    Exit;
  B1430:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+(v4))] := v3;
    v6 := D.Global(17);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(18)];
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Check(D.Frame^+18)];
    if (v9<0) or (v9>99) then D.Trap('range');
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 1450;
    D.Invoke(D.Target(1),31);
    Exit;
  B1450:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1455;
    D.Enter(1,D.Frame^);
    Exit;
  B1455:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    if (v5<0) or (v5>99) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(5)];
    v15 := D.Words[D.Check(D.Frame^+18)];
    if (v15<0) or (v15>99) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v14)+(v15))];
    v17 := LongInt(Int64(v16) + (1));
    D.ResultWord(v3);
    D.ResultWord(v13);
    D.ResultWord(v17);
    PC := 1487;
    D.Enter(6,D.Frame^);
    Exit;
  B1487:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    PC := 1495;
    D.Enter(7,D.Frame^);
    Exit;
  B1495:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1503;
    D.Invoke(D.Target(1),16);
    Exit;
  B1503:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1508;
    D.Enter(1,D.Frame^);
    Exit;
  B1508:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(8);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  B1520:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Global(13)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*20);
    D.Words[D.Check(Int64(v2)+1)] := v5;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v6 := D.Pool()+89;
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+21)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 1554;
    D.Invoke(D.Target(7),4);
    Exit;
  B1554:
    D.Release(3);
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(13);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1567, B1578, B1580, B1591, B1602, B1623, B1625, B1637, B1639, B1665, B1670, B1681, B1686, B1697, B1702, B1707, B1718, B1723, B1732, B1737, B1742, B1753, B1758, B1767, B1772, B1777, B1788, B1793, B1802, B1807, B1812, B1821, B1826, B1835, B1840, B1848, B1853, B1861, B1866, B1874, B1879, B1887, B1892, B1899, B1904;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1567: goto B1567;
      1578: goto B1578;
      1580: goto B1580;
      1591: goto B1591;
      1602: goto B1602;
      1623: goto B1623;
      1625: goto B1625;
      1637: goto B1637;
      1639: goto B1639;
      1665: goto B1665;
      1670: goto B1670;
      1681: goto B1681;
      1686: goto B1686;
      1697: goto B1697;
      1702: goto B1702;
      1707: goto B1707;
      1718: goto B1718;
      1723: goto B1723;
      1732: goto B1732;
      1737: goto B1737;
      1742: goto B1742;
      1753: goto B1753;
      1758: goto B1758;
      1767: goto B1767;
      1772: goto B1772;
      1777: goto B1777;
      1788: goto B1788;
      1793: goto B1793;
      1802: goto B1802;
      1807: goto B1807;
      1812: goto B1812;
      1821: goto B1821;
      1826: goto B1826;
      1835: goto B1835;
      1840: goto B1840;
      1848: goto B1848;
      1853: goto B1853;
      1861: goto B1861;
      1866: goto B1866;
      1874: goto B1874;
      1879: goto B1879;
      1887: goto B1887;
      1892: goto B1892;
      1899: goto B1899;
      1904: goto B1904;
    else D.Trap('invalid continuation') end;
  B1567:
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.ResultWord(45);
    D.ResultWord(105);
    PC := 1578;
    D.Invoke(D.Target(8),3);
    Exit;
  B1578:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1580); goto B1580 end;
  B1580:
    v1 := D.Pool()+90;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1591;
    D.Invoke(D.Target(5),5);
    Exit;
  B1591:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1665); goto B1665 end else begin D.Step(1602); goto B1602 end;
  B1602:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    v6 := D.Check(Int64(v5)+16);
    D.Words[D.Check(D.Frame^+10)] := v6;
    D.ResultWord(45);
    D.ResultWord(105);
    PC := 1623;
    D.Invoke(D.Target(8),3);
    Exit;
  B1623:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1639); goto B1639 end else begin D.Step(1625); goto B1625 end;
  B1625:
    v1 := D.Pool()+96;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1637;
    D.Invoke(D.Target(5),5);
    Exit;
  B1637:
    D.Release(1);
    begin D.Step(1639); goto B1639 end;
  B1639:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(7)];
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
    if v11=0 then begin D.Step(1602); goto B1602 end else begin D.Step(1665); goto B1665 end;
  B1665:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 1670;
    D.Invoke(D.Target(1),17);
    Exit;
  B1670:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := D.Global(17);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1681;
    D.Invoke(D.Target(1),31);
    Exit;
  B1681:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1686;
    D.Enter(1,D.Frame^);
    Exit;
  B1686:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(17)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1697;
    D.Invoke(D.Target(1),31);
    Exit;
  B1697:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1702;
    D.Enter(1,D.Frame^);
    Exit;
  B1702:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 1707;
    D.Invoke(D.Target(1),17);
    Exit;
  B1707:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := D.Global(15);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1718;
    D.Invoke(D.Target(1),31);
    Exit;
  B1718:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1723;
    D.Enter(1,D.Frame^);
    Exit;
  B1723:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Global(15)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1732;
    D.Invoke(D.Target(1),31);
    Exit;
  B1732:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1737;
    D.Enter(1,D.Frame^);
    Exit;
  B1737:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 1742;
    D.Invoke(D.Target(1),17);
    Exit;
  B1742:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := D.Global(10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1753;
    D.Invoke(D.Target(1),31);
    Exit;
  B1753:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1758;
    D.Enter(1,D.Frame^);
    Exit;
  B1758:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1767;
    D.Invoke(D.Target(1),31);
    Exit;
  B1767:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1772;
    D.Enter(1,D.Frame^);
    Exit;
  B1772:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 1777;
    D.Invoke(D.Target(1),17);
    Exit;
  B1777:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := D.Global(8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1788;
    D.Invoke(D.Target(1),31);
    Exit;
  B1788:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1793;
    D.Enter(1,D.Frame^);
    Exit;
  B1793:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(8)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1802;
    D.Invoke(D.Target(1),31);
    Exit;
  B1802:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1807;
    D.Enter(1,D.Frame^);
    Exit;
  B1807:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 1812;
    D.Invoke(D.Target(1),17);
    Exit;
  B1812:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v2);
    D.ResultWord(64);
    D.ResultWord(0);
    PC := 1821;
    D.Invoke(D.Target(1),16);
    Exit;
  B1821:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1826;
    D.Enter(1,D.Frame^);
    Exit;
  B1826:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    PC := 1835;
    D.Invoke(D.Target(1),31);
    Exit;
  B1835:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1840;
    D.Enter(1,D.Frame^);
    Exit;
  B1840:
    v1 := D.Words[D.Global(18)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1848;
    D.Invoke(D.Target(1),31);
    Exit;
  B1848:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1853;
    D.Enter(1,D.Frame^);
    Exit;
  B1853:
    v1 := D.Words[D.Global(18)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1861;
    D.Invoke(D.Target(1),31);
    Exit;
  B1861:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1866;
    D.Enter(1,D.Frame^);
    Exit;
  B1866:
    v1 := D.Words[D.Global(18)];
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1874;
    D.Invoke(D.Target(1),31);
    Exit;
  B1874:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1879;
    D.Enter(1,D.Frame^);
    Exit;
  B1879:
    v1 := D.Words[D.Global(18)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1887;
    D.Invoke(D.Target(1),31);
    Exit;
  B1887:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1892;
    D.Enter(1,D.Frame^);
    Exit;
  B1892:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1899;
    D.Invoke(D.Target(1),16);
    Exit;
  B1899:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1904;
    D.Enter(1,D.Frame^);
    Exit;
  B1904:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1905, B1918, B1923;
  var v1, v2: LongInt;
  begin
    case PC of
      1905: goto B1905;
      1918: goto B1918;
      1923: goto B1923;
    else D.Trap('invalid continuation') end;
  B1905:
    v1 := D.Words[D.Global(18)];
    v2 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(180);
    PC := 1918;
    D.Invoke(D.Target(1),31);
    Exit;
  B1918:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1923;
    D.Enter(1,D.Frame^);
    Exit;
  B1923:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1924, B1937, B1949, B1954, B1956, B1971, B1976, B1999, B2013, B2018, B2027;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1924: goto B1924;
      1937: goto B1937;
      1949: goto B1949;
      1954: goto B1954;
      1956: goto B1956;
      1971: goto B1971;
      1976: goto B1976;
      1999: goto B1999;
      2013: goto B2013;
      2018: goto B2018;
      2027: goto B2027;
    else D.Trap('invalid continuation') end;
  B1924:
    D.Reserve(3);
    v1 := D.Words[D.Global(13)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2027); goto B2027 end else begin D.Step(1937); goto B1937 end;
  B1937:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1949;
    D.Invoke(D.Target(1),31);
    Exit;
  B1949:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1954;
    D.Enter(1,D.Frame^);
    Exit;
  B1954:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1956); goto B1956 end;
  B1956:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>79) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    if v5=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1971); goto B1971 end;
  B1971:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1956); goto B1956 end;
  B1976:
    v1 := D.Words[D.Global(11)];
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
    if v8=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1999); goto B1999 end;
  B1999:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*20);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2013;
    D.Invoke(D.Target(1),31);
    Exit;
  B2013:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2018;
    D.Enter(1,D.Frame^);
    Exit;
  B2018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1937); goto B1937 end else begin D.Step(2027); goto B2027 end;
  B2027:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2028, B2047, B2069, B2079, B2092, B2156, B2164, B2169, B2177, B2182, B2189, B2194;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      2028: goto B2028;
      2047: goto B2047;
      2069: goto B2069;
      2079: goto B2079;
      2092: goto B2092;
      2156: goto B2156;
      2164: goto B2164;
      2169: goto B2169;
      2177: goto B2177;
      2182: goto B2182;
      2189: goto B2189;
      2194: goto B2194;
    else D.Trap('invalid continuation') end;
  B2028:
    D.Reserve(5);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(2069); goto B2069 end else begin D.Step(2047); goto B2047 end;
  B2047:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(9)];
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
    if v10=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 258;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 2079;
    D.Invoke(D.Target(9),1);
    Exit;
  B2079:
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
    v7 := D.Words[D.Global(18)];
    D.ResultWord(v7);
    PC := 2092;
    D.Invoke(D.Target(1),17);
    Exit;
  B2092:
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
    v8 := D.Words[D.Global(21)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(Int64(v7)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v11)+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Global(13)];
    v15 := LongInt(Int64(v14) + (1));
    v16 := LongInt(Int64(v15) + (2));
    D.Words[D.Check(Int64(v13)+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Global(13)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(Int64(v17)+8)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v20)+9)] := 2;
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+10)] := 0;
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v22)+11)] := 0;
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := LongInt(Int64(v23) + (12));
    v25 := D.Pool()+98;
    v26 := D.Words[D.Check(Int64(v25)+0)];
    D.Words[D.Check(Int64(v24)+0)] := v26;
    v27 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v27)+13)] := 0;
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v28)+14)] := 0;
    v29 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v29)+15)] := 0;
    v30 := D.Words[D.Global(18)];
    D.ResultWord(v30);
    PC := 2156;
    D.Invoke(D.Target(1),17);
    Exit;
  B2156:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(18)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2164;
    D.Invoke(D.Target(1),16);
    Exit;
  B2164:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2169;
    D.Enter(1,D.Frame^);
    Exit;
  B2169:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(64);
    PC := 2177;
    D.Invoke(D.Target(1),31);
    Exit;
  B2177:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2182;
    D.Enter(1,D.Frame^);
    Exit;
  B2182:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2189;
    D.Invoke(D.Target(1),16);
    Exit;
  B2189:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2194;
    D.Enter(1,D.Frame^);
    Exit;
  B2194:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2195, B2206;
  var v1, v2: LongInt;
  begin
    case PC of
      2195: goto B2195;
      2206: goto B2206;
    else D.Trap('invalid continuation') end;
  B2195:
    v1 := D.Pool()+99;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(47);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2206;
    D.Invoke(D.Target(5),5);
    Exit;
  B2206:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2207, B2215, B2221, B2227, B2233, B2238, B2251, B2262, B2266, B2267, B2282;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2207: goto B2207;
      2215: goto B2215;
      2221: goto B2221;
      2227: goto B2227;
      2233: goto B2233;
      2238: goto B2238;
      2251: goto B2251;
      2262: goto B2262;
      2266: goto B2266;
      2267: goto B2267;
      2282: goto B2282;
    else D.Trap('invalid continuation') end;
  B2207:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2215;
    D.Invoke(D.Target(7),1);
    Exit;
  B2215:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2221;
    D.Invoke(D.Target(7),1);
    Exit;
  B2221:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2267); goto B2267 end else begin D.Step(2227); goto B2227 end;
  B2227:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(2233); goto B2233 end;
  B2233:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2238); goto B2238 end;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2251); goto B2251 end;
  B2251:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(2233); goto B2233 end;
  B2262:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2267); goto B2267 end else begin D.Step(2266); goto B2266 end;
  B2266:
    D.ReturnFrame();
    Exit;
  B2267:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 2282;
    D.Invoke(D.Target(7),5);
    Exit;
  B2282:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2285, B2306, B2307, B2310, B2330, B2332, B2341, B2346, B2348, B2352, B2374, B2383, B2404, B2410, B2433, B2440, B2449, B2454, B2462, B2479, B2480, B2481, B2482, B2483, B2499, B2511, B2521, B2528, B2533;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2285: goto B2285;
      2306: goto B2306;
      2307: goto B2307;
      2310: goto B2310;
      2330: goto B2330;
      2332: goto B2332;
      2341: goto B2341;
      2346: goto B2346;
      2348: goto B2348;
      2352: goto B2352;
      2374: goto B2374;
      2383: goto B2383;
      2404: goto B2404;
      2410: goto B2410;
      2433: goto B2433;
      2440: goto B2440;
      2449: goto B2449;
      2454: goto B2454;
      2462: goto B2462;
      2479: goto B2479;
      2480: goto B2480;
      2481: goto B2481;
      2482: goto B2482;
      2483: goto B2483;
      2499: goto B2499;
      2511: goto B2511;
      2521: goto B2521;
      2528: goto B2528;
      2533: goto B2533;
    else D.Trap('invalid continuation') end;
  B2285:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(24)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(25)] := v1;
    D.Words[D.Global(2)] := 0;
    v2 := D.ExternalWord(D.Target(8),3);
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(2310); goto B2310 end else begin D.Step(2306); goto B2306 end;
  B2306:
    PC := 2307;
    D.Enter(14,D.Frame^);
    Exit;
  B2307:
    D.Finished^ := True;
    Exit;
  B2310:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(8)] := 0;
    D.ResultWord(45);
    D.ResultWord(97);
    PC := 2330;
    D.Invoke(D.Target(8),3);
    Exit;
  B2330:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2348); goto B2348 end else begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.Global(3);
    v2 := D.Pool()+111;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2341;
    D.Invoke(D.Target(1),62);
    Exit;
  B2341:
    v1 := D.Pool()+112;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2346;
    D.Enter(1,D.Frame^);
    Exit;
  B2346:
    begin D.Step(2352); goto B2352 end;
  B2348:
    v1 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Global(3)] := v1;
    begin D.Step(2352); goto B2352 end;
  B2352:
    v1 := D.Words[D.Global(19)];
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2374;
    D.Invoke(D.Target(7),3);
    Exit;
  B2374:
    v1 := D.Words[D.Global(19)];
    v2 := D.Pool()+113;
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2383;
    D.Enter(15,D.Frame^);
    Exit;
  B2383:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v3 := D.Words[D.Global(19)];
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(0);
    D.SaveValues();
    v4 := D.Words[D.Global(19)];
    D.ResultWord(v4);
    D.ResultWord(79);
    PC := 2404;
    D.Invoke(D.Target(7),1);
    Exit;
  B2404:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (4));
    D.ResultWord(v3);
    PC := 2410;
    D.Invoke(D.Target(7),9);
    Exit;
  B2410:
    D.Release(2);
    D.Words[D.Global(21)] := 0;
    D.Words[D.Global(22)] := 0;
    v1 := D.Global(18);
    D.Store(v1);
    v2 := D.Words[D.Global(19)];
    v3 := D.Pool()+115;
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 2433;
    D.Invoke(D.Target(1),2);
    Exit;
  B2433:
    D.Release(1);
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2440;
    D.Enter(1,D.Frame^);
    Exit;
  B2440:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4096);
    PC := 2449;
    D.Invoke(D.Target(1),28);
    Exit;
  B2449:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2454;
    D.Enter(1,D.Frame^);
    Exit;
  B2454:
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(96);
    D.ResultWord(0);
    PC := 2462;
    D.Invoke(D.Target(1),16);
    Exit;
  B2462:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := LongInt(Int64(1) + (1));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 2479;
    D.Enter(9,D.Frame^);
    Exit;
  B2479:
    PC := 2480;
    D.Enter(10,D.Frame^);
    Exit;
  B2480:
    PC := 2481;
    D.Enter(13,D.Frame^);
    Exit;
  B2481:
    PC := 2482;
    D.Enter(11,D.Frame^);
    Exit;
  B2482:
    PC := 2483;
    D.Enter(12,D.Frame^);
    Exit;
  B2483:
    v1 := D.Pool()+116;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(20)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.SaveValues();
    v4 := D.Words[D.Global(18)];
    D.ResultWord(v4);
    PC := 2499;
    D.Invoke(D.Target(1),18);
    Exit;
  B2499:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := KronosDivide(v2,1000,kdDiv);
    D.Store(v3);
    D.SaveValues();
    v4 := D.Words[D.Global(18)];
    D.ResultWord(v4);
    PC := 2511;
    D.Invoke(D.Target(1),18);
    Exit;
  B2511:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := KronosDivide(v2,1000,kdMod);
    D.Store(v3);
    D.ResultWord(2);
    PC := 2521;
    D.Invoke(D.Target(5),5);
    Exit;
  B2521:
    D.Release(3);
    v1 := D.Global(18);
    D.ResultWord(v1);
    PC := 2528;
    D.Invoke(D.Target(1),3);
    Exit;
  B2528:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 2533;
    D.Enter(1,D.Frame^);
    Exit;
  B2533:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..102: Routine1;
    103..205: Routine2;
    217..235: Routine3;
    236..331: Routine4;
    332..489: Routine5;
    490..678: Routine6;
    679..700: Routine7;
    701..779: Routine8;
    785..1554: Routine9;
    1567..1904: Routine10;
    1905..1923: Routine11;
    1924..2027: Routine12;
    2028..2194: Routine13;
    2195..2206: Routine14;
    2207..2282: Routine15;
    2285..2533: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
