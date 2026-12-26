unit ExAot201_dicFile;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from abc_new/dicFile.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init201(var Image: TCodeModule);
procedure Run201(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init201(var Image: TCodeModule);
  const DataBytes: array[0..219] of Byte = (
    100,105,99,70,105,108,101,0,78,111,32,109,101,109,111,114,121,32,102,111,114,32,100,105,99,116,105,111,110,97,114,121,
    46,92,110,0,73,79,32,101,114,114,111,114,58,32,37,37,115,46,92,110,0,0,0,0,46,0,0,0,37,115,0,0,
    97,98,99,0,114,119,0,0,97,98,99,0,114,119,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    29,11,0,0,17,1,0,0,210,2,0,0,255,1,0,0,164,7,0,0,251,9,0,0,87,9,0,0,35,8,0,0,
    227,10,0,0,109,2,0,0,116,0,0,0,135,0,0,0,162,0,0,0,226,0,0,0,7,1,0,0,168,3,0,0,
    131,4,0,0,114,5,0,0,146,6,0,0,30,6,0,0,34,7,0,0,200,7,0,0,69,8,0,0,170,8,0,0,
    130,9,0,0,32,10,0,0,96,10,0,0,172,10,0,0,28,11,0,0,4,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'dicFile'; Path := Name+'.pas';
    Pool := 24; Procs := 29; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 14; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 36;
    Imports[2].Target := 37;
    Imports[3].Target := 34;
    Imports[4].Target := 43;
    Imports[5].Target := 56;
  end end;

procedure Run201(var PC: Integer; const D: TDirectContext);
  procedure Routine10;
  label B116, B119, B130, B134;
  var v1, v2: LongInt;
  begin
    case PC of
      116: goto B116;
      119: goto B119;
      130: goto B130;
      134: goto B134;
    else D.Trap('invalid continuation') end;
  B116:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    PC := 119;
    D.IndirectCall();
    Exit;
  B119:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 130;
    D.Invoke(D.Target(6),5);
    Exit;
  B130:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B134:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B135, B140, B141, B144, B158, B161;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      135: goto B135;
      140: goto B140;
      141: goto B141;
      144: goto B144;
      158: goto B158;
      161: goto B161;
    else D.Trap('invalid continuation') end;
  B135:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(141); goto B141 end else begin D.Step(140); goto B140 end;
  B140:
    D.ReturnFrame();
    Exit;
  B141:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    PC := 144;
    D.IndirectCall();
    Exit;
  B144:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 158;
    D.Invoke(D.Target(6),7);
    Exit;
  B158:
    D.Finished^ := True;
    Exit;
  B161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B162, B171, B174, B179, B189, B199, B204, B209, B219, B225;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      162: goto B162;
      171: goto B171;
      174: goto B174;
      179: goto B179;
      189: goto B189;
      199: goto B199;
      204: goto B204;
      209: goto B209;
      219: goto B219;
      225: goto B225;
    else D.Trap('invalid continuation') end;
  B162:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 171;
    D.Invoke(D.Target(3),1);
    Exit;
  B171:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(204); goto B204 end else begin D.Step(179); goto B179 end;
  B179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 47);
    if v5=0 then begin D.Step(204); goto B204 end else begin D.Step(189); goto B189 end;
  B189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(204); goto B204 end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(174); goto B174 end;
  B204:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(225); goto B225 end else begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(225); goto B225 end else begin D.Step(219); goto B219 end;
  B219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(225); goto B225 end;
  B225:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B226, B236, B260;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      226: goto B226;
      236: goto B236;
      260: goto B260;
    else D.Trap('invalid continuation') end;
  B226:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Pool()+14;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 236;
    D.Invoke(D.Target(3),2);
    Exit;
  B236:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+15;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 260;
    D.Invoke(D.Target(3),5);
    Exit;
  B260:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B263, B267, B272;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      263: goto B263;
      267: goto B267;
      272: goto B272;
    else D.Trap('invalid continuation') end;
  B263:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 267;
    D.Enter(12,D.Frame^);
    Exit;
  B267:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 272;
    D.Enter(13,D.Frame^);
    Exit;
  B272:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B273, B284, B293, B301, B302, B304, B315, B324, B325, B338, B344, B349, B356, B375, B404, B421, B427, B440, B451, B453, B454, B463, B472, B504;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      273: goto B273;
      284: goto B284;
      293: goto B293;
      301: goto B301;
      302: goto B302;
      304: goto B304;
      315: goto B315;
      324: goto B324;
      325: goto B325;
      338: goto B338;
      344: goto B344;
      349: goto B349;
      356: goto B356;
      375: goto B375;
      404: goto B404;
      421: goto B421;
      427: goto B427;
      440: goto B440;
      451: goto B451;
      453: goto B453;
      454: goto B454;
      463: goto B463;
      472: goto B472;
      504: goto B504;
    else D.Trap('invalid continuation') end;
  B273:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(304); goto B304 end else begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 > 3);
    if v3=0 then begin D.Step(284); goto B284 end else begin D.Step(301); goto B301 end;
  B301:
    PC := 302;
    D.Enter(10,D.Frame^);
    Exit;
  B302:
    begin D.Step(284); goto B284 end;
  B304:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    D.ResultWord(12332);
    PC := 315;
    D.Invoke(D.Target(4),4);
    Exit;
  B315:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(325); goto B325 end else begin D.Step(324); goto B324 end;
  B324:
    PC := 325;
    D.Enter(10,D.Frame^);
    Exit;
  B325:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(338); goto B338 end;
  B338:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 63);
    if v2=0 then begin D.Step(375); goto B375 end else begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(375); goto B375 end else begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(375); goto B375 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v8);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(338); goto B338 end;
  B375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>63) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v7,63)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) + (2));
    v12 := D.Pool()+16;
    D.ResultWord(v11);
    D.ResultWord(63);
    D.ResultWord(v12);
    D.ResultWord(3);
    PC := 404;
    D.Enter(14,D.Frame^);
    Exit;
  B404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Pool()+17;
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(63);
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 421;
    D.Invoke(D.Target(5),1);
    Exit;
  B421:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(454); goto B454 end else begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := LongInt(Int64(v1) + (v4));
    D.ResultWord(v5);
    D.ResultWord(12332);
    PC := 440;
    D.Invoke(D.Target(4),5);
    Exit;
  B440:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.ExternalWord(D.Target(5),9);
    v3 := Ord(v2 = 143);
    if v3=0 then begin D.Step(453); goto B453 end else begin D.Step(451); goto B451 end;
  B451:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B453:
    PC := 454;
    D.Enter(11,D.Frame^);
    Exit;
  B454:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    PC := 463;
    D.Invoke(D.Target(5),18);
    Exit;
  B463:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+18)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 11;
    begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (12320));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>11) then D.Trap('range');
    v5 := -(1);
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (12308));
    v9 := D.Words[D.Check(D.Frame^+7)];
    if (v9<0) or (v9>11) then D.Trap('range');
    D.Words[D.Check(Int64(v8)+(v9))] := 0;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(472); goto B472 end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+19)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B511, B520, B521, B525, B537, B556, B557, B576, B577, B588, B597, B604, B619, B620;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      511: goto B511;
      520: goto B520;
      521: goto B521;
      525: goto B525;
      537: goto B537;
      556: goto B556;
      557: goto B557;
      576: goto B576;
      577: goto B577;
      588: goto B588;
      597: goto B597;
      604: goto B604;
      619: goto B619;
      620: goto B620;
    else D.Trap('invalid continuation') end;
  B511:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(521); goto B521 end else begin D.Step(520); goto B520 end;
  B520:
    D.ReturnFrame();
    Exit;
  B521:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 11;
    begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (12308));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>11) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    if v5=0 then begin D.Step(588); goto B588 end else begin D.Step(537); goto B537 end;
  B537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (12320));
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>11) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := LongInt(Cardinal(v8) shl (12 and 31));
    D.ResultWord(v3);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 556;
    D.Invoke(D.Target(5),16);
    Exit;
  B556:
    PC := 557;
    D.Enter(11,D.Frame^);
    Exit;
  B557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(Int64(v5)+20);
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>11) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (10 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    D.ResultWord(v3);
    D.ResultWord(v9);
    D.ResultWord(4096);
    PC := 576;
    D.Invoke(D.Target(5),31);
    Exit;
  B576:
    PC := 577;
    D.Enter(11,D.Frame^);
    Exit;
  B577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (12308));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>11) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 0;
    begin D.Step(588); goto B588 end;
  B588:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(525); goto B525 end else begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 604;
    D.Invoke(D.Target(5),3);
    Exit;
  B604:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v4))] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(12332);
    PC := 619;
    D.Invoke(D.Target(4),5);
    Exit;
  B619:
    PC := 620;
    D.Enter(11,D.Frame^);
    Exit;
  B620:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B621, B627, B636, B646, B657, B674, B675, B692, B693, B703, B712, B721;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      621: goto B621;
      627: goto B627;
      636: goto B636;
      646: goto B646;
      657: goto B657;
      674: goto B674;
      675: goto B675;
      692: goto B692;
      693: goto B693;
      703: goto B703;
      712: goto B712;
      721: goto B721;
    else D.Trap('invalid continuation') end;
  B621:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(712); goto B712 end else begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 11;
    begin D.Step(646); goto B646 end;
  B646:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12308));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>11) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    if v4=0 then begin D.Step(703); goto B703 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (12320));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>11) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := LongInt(Cardinal(v6) shl (12 and 31));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 674;
    D.Invoke(D.Target(5),16);
    Exit;
  B674:
    PC := 675;
    D.Enter(11,D.Frame^);
    Exit;
  B675:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>11) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (10 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4096);
    PC := 692;
    D.Invoke(D.Target(5),31);
    Exit;
  B692:
    PC := 693;
    D.Enter(11,D.Frame^);
    Exit;
  B693:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12308));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>11) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    begin D.Step(703); goto B703 end;
  B703:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(646); goto B646 end else begin D.Step(712); goto B712 end;
  B712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(627); goto B627 end else begin D.Step(721); goto B721 end;
  B721:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B722, B733, B742, B750, B751, B753, B760, B766, B767, B780, B786, B791, B798, B817, B846, B865, B873, B888, B889, B898, B930;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      722: goto B722;
      733: goto B733;
      742: goto B742;
      750: goto B750;
      751: goto B751;
      753: goto B753;
      760: goto B760;
      766: goto B766;
      767: goto B767;
      780: goto B780;
      786: goto B786;
      791: goto B791;
      798: goto B798;
      817: goto B817;
      846: goto B846;
      865: goto B865;
      873: goto B873;
      888: goto B888;
      889: goto B889;
      898: goto B898;
      930: goto B930;
    else D.Trap('invalid continuation') end;
  B722:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(753); goto B753 end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 > 3);
    if v3=0 then begin D.Step(733); goto B733 end else begin D.Step(750); goto B750 end;
  B750:
    PC := 751;
    D.Enter(10,D.Frame^);
    Exit;
  B751:
    begin D.Step(733); goto B733 end;
  B753:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(12332);
    PC := 760;
    D.Invoke(D.Target(4),4);
    Exit;
  B760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(767); goto B767 end else begin D.Step(766); goto B766 end;
  B766:
    PC := 767;
    D.Enter(10,D.Frame^);
    Exit;
  B767:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(780); goto B780 end;
  B780:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 63);
    if v2=0 then begin D.Step(817); goto B817 end else begin D.Step(786); goto B786 end;
  B786:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(817); goto B817 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(817); goto B817 end else begin D.Step(798); goto B798 end;
  B798:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v8);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(780); goto B780 end;
  B817:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>63) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v7,63)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) + (2));
    v12 := D.Pool()+18;
    D.ResultWord(v11);
    D.ResultWord(63);
    D.ResultWord(v12);
    D.ResultWord(3);
    PC := 846;
    D.Enter(14,D.Frame^);
    Exit;
  B846:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Pool()+19;
    D.ResultWord(v6);
    D.ResultWord(63);
    D.ResultWord(v7);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 865;
    D.Invoke(D.Target(5),2);
    Exit;
  B865:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(889); goto B889 end else begin D.Step(873); goto B873 end;
  B873:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v4))] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(12332);
    PC := 888;
    D.Invoke(D.Target(4),5);
    Exit;
  B888:
    PC := 889;
    D.Enter(11,D.Frame^);
    Exit;
  B889:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+18)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 11;
    begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (12320));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>11) then D.Trap('range');
    v5 := -(1);
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (12308));
    v9 := D.Words[D.Check(D.Frame^+7)];
    if (v9<0) or (v9>11) then D.Trap('range');
    D.Words[D.Check(Int64(v8)+(v9))] := 0;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(898); goto B898 end else begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+19)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B936, B951, B953, B967, B975, B998, B1015, B1016, B1033, B1034, B1044, B1071, B1072, B1089, B1095, B1103, B1104, B1106, B1116, B1123, B1127, B1128, B1148;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      936: goto B936;
      951: goto B951;
      953: goto B953;
      967: goto B967;
      975: goto B975;
      998: goto B998;
      1015: goto B1015;
      1016: goto B1016;
      1033: goto B1033;
      1034: goto B1034;
      1044: goto B1044;
      1071: goto B1071;
      1072: goto B1072;
      1089: goto B1089;
      1095: goto B1095;
      1103: goto B1103;
      1104: goto B1104;
      1106: goto B1106;
      1116: goto B1116;
      1123: goto B1123;
      1127: goto B1127;
      1128: goto B1128;
      1148: goto B1148;
    else D.Trap('invalid continuation') end;
  B936:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,10 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and (1023);
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(951); goto B951 end;
  B951:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(953); goto B953 end;
  B953:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12320));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>11) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 = v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1106); goto B1106 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2 > 11);
    if v3=0 then begin D.Step(953); goto B953 end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := KronosDivide(v2,12,kdMod);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v4)+19)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (12308));
    v9 := D.Words[D.Check(D.Frame^+10)];
    if (v9<0) or (v9>11) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    if v10=0 then begin D.Step(1044); goto B1044 end else begin D.Step(998); goto B998 end;
  B998:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (12320));
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>11) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := LongInt(Cardinal(v6) shl (12 and 31));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 1015;
    D.Invoke(D.Target(5),16);
    Exit;
  B1015:
    PC := 1016;
    D.Enter(11,D.Frame^);
    Exit;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>11) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (10 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4096);
    PC := 1033;
    D.Invoke(D.Target(5),31);
    Exit;
  B1033:
    PC := 1034;
    D.Enter(11,D.Frame^);
    Exit;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12308));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>11) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12320));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>11) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (12320));
    v9 := D.Words[D.Check(D.Frame^+10)];
    if (v9<0) or (v9>11) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    v11 := LongInt(Cardinal(v10) shl (12 and 31));
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(0);
    PC := 1071;
    D.Invoke(D.Target(5),16);
    Exit;
  B1071:
    PC := 1072;
    D.Enter(11,D.Frame^);
    Exit;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>11) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (10 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4096);
    PC := 1089;
    D.Invoke(D.Target(5),30);
    Exit;
  B1089:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(953); goto B953 end else begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := Ord(v1 <> 163);
    if v2=0 then begin D.Step(953); goto B953 end else begin D.Step(1103); goto B1103 end;
  B1103:
    PC := 1104;
    D.Enter(11,D.Frame^);
    Exit;
  B1104:
    begin D.Step(953); goto B953 end;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>11) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (10 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(1116); goto B1116 end;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 1024);
    if v2=0 then begin D.Step(1148); goto B1148 end else begin D.Step(1123); goto B1123 end;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1127); goto B1127 end;
  B1127:
    D.ReturnFrame();
    Exit;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(1116); goto B1116 end;
  B1148:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(951); goto B951 end;
  end;
  procedure Routine16;
  label B1155, B1170, B1172, B1186, B1194, B1217, B1234, B1235, B1252, B1253, B1263, B1290, B1291, B1308, B1314, B1322, B1323, B1325, B1335, B1342, B1346, B1357, B1377;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1155: goto B1155;
      1170: goto B1170;
      1172: goto B1172;
      1186: goto B1186;
      1194: goto B1194;
      1217: goto B1217;
      1234: goto B1234;
      1235: goto B1235;
      1252: goto B1252;
      1253: goto B1253;
      1263: goto B1263;
      1290: goto B1290;
      1291: goto B1291;
      1308: goto B1308;
      1314: goto B1314;
      1322: goto B1322;
      1323: goto B1323;
      1325: goto B1325;
      1335: goto B1335;
      1342: goto B1342;
      1346: goto B1346;
      1357: goto B1357;
      1377: goto B1377;
    else D.Trap('invalid continuation') end;
  B1155:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,10 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and (1023);
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(1170); goto B1170 end;
  B1170:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1172); goto B1172 end;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12320));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>11) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 = v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1186); goto B1186 end;
  B1186:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2 > 11);
    if v3=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := KronosDivide(v2,12,kdMod);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(Int64(v4)+19)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (12308));
    v9 := D.Words[D.Check(D.Frame^+10)];
    if (v9<0) or (v9>11) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    if v10=0 then begin D.Step(1263); goto B1263 end else begin D.Step(1217); goto B1217 end;
  B1217:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (12320));
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>11) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := LongInt(Cardinal(v6) shl (12 and 31));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 1234;
    D.Invoke(D.Target(5),16);
    Exit;
  B1234:
    PC := 1235;
    D.Enter(11,D.Frame^);
    Exit;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>11) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (10 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4096);
    PC := 1252;
    D.Invoke(D.Target(5),31);
    Exit;
  B1252:
    PC := 1253;
    D.Enter(11,D.Frame^);
    Exit;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12308));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>11) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    begin D.Step(1263); goto B1263 end;
  B1263:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12320));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>11) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (12320));
    v9 := D.Words[D.Check(D.Frame^+10)];
    if (v9<0) or (v9>11) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    v11 := LongInt(Cardinal(v10) shl (12 and 31));
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(0);
    PC := 1290;
    D.Invoke(D.Target(5),16);
    Exit;
  B1290:
    PC := 1291;
    D.Enter(11,D.Frame^);
    Exit;
  B1291:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(Int64(v3)+20);
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>11) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (10 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(4096);
    PC := 1308;
    D.Invoke(D.Target(5),30);
    Exit;
  B1308:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1314); goto B1314 end;
  B1314:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := Ord(v1 <> 163);
    if v2=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1322); goto B1322 end;
  B1322:
    PC := 1323;
    D.Enter(11,D.Frame^);
    Exit;
  B1323:
    begin D.Step(1172); goto B1172 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(Int64(v1)+20);
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>11) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (10 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 1024);
    if v2=0 then begin D.Step(1377); goto B1377 end else begin D.Step(1342); goto B1342 end;
  B1342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1346); goto B1346 end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12308));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>11) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 1;
    D.ReturnFrame();
    Exit;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(1335); goto B1335 end;
  B1377:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (12308));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>11) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v4 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1170); goto B1170 end;
  end;
  procedure Routine17;
  label B1394, B1399, B1405, B1413, B1424, B1435, B1444, B1446, B1454, B1459, B1464, B1477, B1489, B1497, B1499, B1522, B1525, B1527, B1532, B1538, B1546, B1562;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1394: goto B1394;
      1399: goto B1399;
      1405: goto B1405;
      1413: goto B1413;
      1424: goto B1424;
      1435: goto B1435;
      1444: goto B1444;
      1446: goto B1446;
      1454: goto B1454;
      1459: goto B1459;
      1464: goto B1464;
      1477: goto B1477;
      1489: goto B1489;
      1497: goto B1497;
      1499: goto B1499;
      1522: goto B1522;
      1525: goto B1525;
      1527: goto B1527;
      1532: goto B1532;
      1538: goto B1538;
      1546: goto B1546;
      1562: goto B1562;
    else D.Trap('invalid continuation') end;
  B1394:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1399); goto B1399 end;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1459); goto B1459 end else begin D.Step(1405); goto B1405 end;
  B1405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1459); goto B1459 end else begin D.Step(1413); goto B1413 end;
  B1413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 < 32);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1444); goto B1444 end end else begin D.Step(1424); goto B1424 end;
  B1424:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 128);
    if v4=0 then begin D.Step(1454); goto B1454 end else begin D.Step(1435); goto B1435 end;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 < 192);
    D.ResultWord(v4);
    begin D.Step(1444); goto B1444 end;
  B1444:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1454); goto B1454 end else begin D.Step(1446); goto B1446 end;
  B1446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1399); goto B1399 end;
  B1459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1489); goto B1489 end else begin D.Step(1464); goto B1464 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(1489); goto B1489 end else begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    begin D.Step(1459); goto B1459 end;
  B1489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(1532); goto B1532 end else begin D.Step(1497); goto B1497 end;
  B1497:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1499); goto B1499 end;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v8 = 255);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(1525); goto B1525 end end else begin D.Step(1522); goto B1522 end;
  B1522:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1527); goto B1527 end;
  B1527:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1489); goto B1489 end;
  B1532:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(1546); goto B1546 end else begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,255)] := Byte(0);
    D.ResultWord(64);
    D.ReturnFrame();
    Exit;
  B1546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 and (3);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1546); goto B1546 end else begin D.Step(1562); goto B1562 end;
  B1562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,2 and 31);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1566, B1570, B1582, B1592, B1601, B1618, B1626, B1628, B1640, B1645, B1655, B1657, B1666, B1671, B1673, B1675, B1680;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1566: goto B1566;
      1570: goto B1570;
      1582: goto B1582;
      1592: goto B1592;
      1601: goto B1601;
      1618: goto B1618;
      1626: goto B1626;
      1628: goto B1628;
      1640: goto B1640;
      1645: goto B1645;
      1655: goto B1655;
      1657: goto B1657;
      1666: goto B1666;
      1671: goto B1671;
      1673: goto B1673;
      1675: goto B1675;
      1680: goto B1680;
    else D.Trap('invalid continuation') end;
  B1566:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1570); goto B1570 end;
  B1570:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 <> 42);
    if v5=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1582); goto B1582 end;
  B1582:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1592); goto B1592 end;
  B1592:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B1601:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1570); goto B1570 end;
  B1626:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1628:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 = 42);
    if v5=0 then begin D.Step(1645); goto B1645 end else begin D.Step(1640); goto B1640 end;
  B1640:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1628); goto B1628 end;
  B1645:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1655); goto B1655 end;
  B1655:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1657:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(1680); goto B1680 end else begin D.Step(1666); goto B1666 end;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1671;
    D.Enter(19,v3);
    Exit;
  B1671:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1675); goto B1675 end else begin D.Step(1673); goto B1673 end;
  B1673:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1675:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1657); goto B1657 end;
  B1680:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1682, B1690, B1701, B1710, B1719, B1721, B1723, B1732, B1734, B1749, B1757, B1772, B1774, B1776, B1787, B1792, B1801, B1803, B1811, B1815, B1817, B1819, B1824;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1682: goto B1682;
      1690: goto B1690;
      1701: goto B1701;
      1710: goto B1710;
      1719: goto B1719;
      1721: goto B1721;
      1723: goto B1723;
      1732: goto B1732;
      1734: goto B1734;
      1749: goto B1749;
      1757: goto B1757;
      1772: goto B1772;
      1774: goto B1774;
      1776: goto B1776;
      1787: goto B1787;
      1792: goto B1792;
      1801: goto B1801;
      1803: goto B1803;
      1811: goto B1811;
      1815: goto B1815;
      1817: goto B1817;
      1819: goto B1819;
      1824: goto B1824;
    else D.Trap('invalid continuation') end;
  B1682:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1690); goto B1690 end;
  B1690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 42);
    if v4=0 then begin D.Step(1776); goto B1776 end else begin D.Step(1701); goto B1701 end;
  B1701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1723); goto B1723 end else begin D.Step(1710); goto B1710 end;
  B1710:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1719); goto B1719 end;
  B1719:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B1721:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1734); goto B1734 end else begin D.Step(1732); goto B1732 end;
  B1732:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B1734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v3 = v6);
    if v7=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1749); goto B1749 end;
  B1749:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(1690); goto B1690 end;
  B1757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(1774); goto B1774 end else begin D.Step(1772); goto B1772 end;
  B1772:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B1774:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 42);
    if v4=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1787); goto B1787 end;
  B1787:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1776); goto B1776 end;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1803); goto B1803 end else begin D.Step(1801); goto B1801 end;
  B1801:
    D.ResultWord(7);
    D.ReturnFrame();
    Exit;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1824); goto B1824 end else begin D.Step(1811); goto B1811 end;
  B1811:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1815;
    D.Enter(19,D.Frame^);
    Exit;
  B1815:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1819); goto B1819 end else begin D.Step(1817); goto B1817 end;
  B1817:
    D.ResultWord(7);
    D.ReturnFrame();
    Exit;
  B1819:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1803); goto B1803 end;
  B1824:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1826, B1846, B1853, B1857, B1865, B1870, B1876, B1882, B1887, B1889, B1891, B1896, B1902, B1909, B1913, B1921, B1930, B1932, B1934, B1939, B1945, B1950, B1952, B1954;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1826: goto B1826;
      1846: goto B1846;
      1853: goto B1853;
      1857: goto B1857;
      1865: goto B1865;
      1870: goto B1870;
      1876: goto B1876;
      1882: goto B1882;
      1887: goto B1887;
      1889: goto B1889;
      1891: goto B1891;
      1896: goto B1896;
      1902: goto B1902;
      1909: goto B1909;
      1913: goto B1913;
      1921: goto B1921;
      1930: goto B1930;
      1932: goto B1932;
      1934: goto B1934;
      1939: goto B1939;
      1945: goto B1945;
      1950: goto B1950;
      1952: goto B1952;
      1954: goto B1954;
    else D.Trap('invalid continuation') end;
  B1826:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(7);
    PC := 1846;
    D.Enter(15,D.Frame^);
    Exit;
  B1846:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 64);
    if v3=0 then begin D.Step(1857); goto B1857 end else begin D.Step(1853); goto B1853 end;
  B1853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 64;
    begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1865;
    D.Enter(15,D.Frame^);
    Exit;
  B1865:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1870;
    D.Enter(18,D.Frame^);
    Exit;
  B1870:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(1891); goto B1891 end else begin D.Step(1876); goto B1876 end;
  B1876:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1891); goto B1891 end else begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1887;
    D.Enter(20,v3);
    Exit;
  B1887:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1891); goto B1891 end else begin D.Step(1889); goto B1889 end;
  B1889:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1891:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1902); goto B1902 end;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 64);
    if v3=0 then begin D.Step(1913); goto B1913 end else begin D.Step(1909); goto B1909 end;
  B1909:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := 64;
    begin D.Step(1913); goto B1913 end;
  B1913:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1921;
    D.Enter(15,D.Frame^);
    Exit;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1930;
    D.IndirectCall();
    Exit;
  B1930:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1932); goto B1932 end;
  B1932:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(2)<32) and Odd(Cardinal(v1) shr (2 and 31)));
    if v2=0 then begin D.Step(1954); goto B1954 end else begin D.Step(1939); goto B1939 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1954); goto B1954 end else begin D.Step(1945); goto B1945 end;
  B1945:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1950;
    D.Enter(20,v3);
    Exit;
  B1950:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1954); goto B1954 end else begin D.Step(1952); goto B1952 end;
  B1952:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1954:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1956, B1971, B1975, B1977, B1978, B1986, B1987, B1990;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1956: goto B1956;
      1971: goto B1971;
      1975: goto B1975;
      1977: goto B1977;
      1978: goto B1978;
      1986: goto B1986;
      1987: goto B1987;
      1990: goto B1990;
    else D.Trap('invalid continuation') end;
  B1956:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 63+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 = 2147483520);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(1975); goto B1975 end end else begin D.Step(1971); goto B1971 end;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1975); goto B1975 end;
  B1975:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1978); goto B1978 end else begin D.Step(1977); goto B1977 end;
  B1977:
    D.ReturnFrame();
    Exit;
  B1978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+20;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1987); goto B1987 end else begin D.Step(1986); goto B1986 end;
  B1986:
    D.ReturnFrame();
    Exit;
  B1987:
    D.ResultWord(0);
    PC := 1990;
    D.Enter(20,D.Frame^);
    Exit;
  B1990:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1992, B2008, B2015, B2019, B2027, B2034, B2044, B2045, B2051, B2058, B2063, B2064, B2070, B2077, B2082;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1992: goto B1992;
      2008: goto B2008;
      2015: goto B2015;
      2019: goto B2019;
      2027: goto B2027;
      2034: goto B2034;
      2044: goto B2044;
      2045: goto B2045;
      2051: goto B2051;
      2058: goto B2058;
      2063: goto B2063;
      2064: goto B2064;
      2070: goto B2070;
      2077: goto B2077;
      2082: goto B2082;
    else D.Trap('invalid continuation') end;
  B1992:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(7);
    PC := 2008;
    D.Enter(15,D.Frame^);
    Exit;
  B2008:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 64);
    if v3=0 then begin D.Step(2019); goto B2019 end else begin D.Step(2015); goto B2015 end;
  B2015:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 64;
    begin D.Step(2019); goto B2019 end;
  B2019:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2027;
    D.Enter(15,D.Frame^);
    Exit;
  B2027:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2045); goto B2045 end else begin D.Step(2034); goto B2034 end;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(7);
    PC := 2044;
    D.Enter(16,D.Frame^);
    Exit;
  B2044:
    D.ReturnFrame();
    Exit;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2064); goto B2064 end else begin D.Step(2051); goto B2051 end;
  B2051:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(2064); goto B2064 end else begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2063;
    D.Enter(21,v3);
    Exit;
  B2063:
    D.ReturnFrame();
    Exit;
  B2064:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2082); goto B2082 end else begin D.Step(2070); goto B2070 end;
  B2070:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2082); goto B2082 end else begin D.Step(2077); goto B2077 end;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2082;
    D.Enter(21,v3);
    Exit;
  B2082:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2083, B2097, B2101, B2103, B2104, B2112, B2113, B2116;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2083: goto B2083;
      2097: goto B2097;
      2101: goto B2101;
      2103: goto B2103;
      2104: goto B2104;
      2112: goto B2112;
      2113: goto B2113;
      2116: goto B2116;
    else D.Trap('invalid continuation') end;
  B2083:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 63+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v6 = 2147483520);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(2101); goto B2101 end end else begin D.Step(2097); goto B2097 end;
  B2097:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(2101); goto B2101 end;
  B2101:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2104); goto B2104 end else begin D.Step(2103); goto B2103 end;
  B2103:
    D.ReturnFrame();
    Exit;
  B2104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+21;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2113); goto B2113 end else begin D.Step(2112); goto B2112 end;
  B2112:
    D.ReturnFrame();
    Exit;
  B2113:
    D.ResultWord(0);
    PC := 2116;
    D.Enter(21,D.Frame^);
    Exit;
  B2116:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2117, B2134, B2150, B2165, B2176, B2186, B2196, B2217;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2117: goto B2117;
      2134: goto B2134;
      2150: goto B2150;
      2165: goto B2165;
      2176: goto B2176;
      2186: goto B2186;
      2196: goto B2196;
      2217: goto B2217;
    else D.Trap('invalid continuation') end;
  B2117:
    D.Reserve(1);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.ResultWord(v5);
    PC := 2134;
    D.Enter(17,D.Frame^);
    Exit;
  B2134:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    v8 := LongInt(Int64(v7) + (7));
    D.Words[D.Check(Int64(v4)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.ResultWord(v11);
    PC := 2150;
    D.Enter(17,D.Frame^);
    Exit;
  B2150:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v4)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.SaveValues();
    D.ResultWord(3);
    PC := 2165;
    D.Invoke(D.Target(2),5);
    Exit;
  B2165:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(7);
    PC := 2176;
    D.Enter(16,D.Frame^);
    Exit;
  B2176:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2186;
    D.Enter(16,D.Frame^);
    Exit;
  B2186:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2196;
    D.Enter(16,D.Frame^);
    Exit;
  B2196:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v2)+18)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := D.Words[D.Check(Int64(v12)+18)];
    v14 := LongInt(Cardinal(v13) shl (2 and 31));
    D.ResultWord(v10);
    D.ResultWord(v14);
    PC := 2217;
    D.Invoke(D.Target(5),20);
    Exit;
  B2217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2218, B2234, B2241, B2245, B2253, B2260, B2266, B2280, B2289, B2299, B2320, B2321, B2328, B2333, B2346, B2349, B2350, B2355, B2356, B2363, B2368, B2381, B2384, B2385, B2390;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2218: goto B2218;
      2234: goto B2234;
      2241: goto B2241;
      2245: goto B2245;
      2253: goto B2253;
      2260: goto B2260;
      2266: goto B2266;
      2280: goto B2280;
      2289: goto B2289;
      2299: goto B2299;
      2320: goto B2320;
      2321: goto B2321;
      2328: goto B2328;
      2333: goto B2333;
      2346: goto B2346;
      2349: goto B2349;
      2350: goto B2350;
      2355: goto B2355;
      2356: goto B2356;
      2363: goto B2363;
      2368: goto B2368;
      2381: goto B2381;
      2384: goto B2384;
      2385: goto B2385;
      2390: goto B2390;
    else D.Trap('invalid continuation') end;
  B2218:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(7);
    PC := 2234;
    D.Enter(15,D.Frame^);
    Exit;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 64);
    if v3=0 then begin D.Step(2245); goto B2245 end else begin D.Step(2241); goto B2241 end;
  B2241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 64;
    begin D.Step(2245); goto B2245 end;
  B2245:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2253;
    D.Enter(15,D.Frame^);
    Exit;
  B2253:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2321); goto B2321 end else begin D.Step(2260); goto B2260 end;
  B2260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2266;
    D.Enter(17,D.Frame^);
    Exit;
  B2266:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(Int64(v6)+18)];
    D.Words[D.Check(Int64(v4)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.SaveValues();
    D.ResultWord(3);
    PC := 2280;
    D.Invoke(D.Target(2),5);
    Exit;
  B2280:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+6)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(7);
    PC := 2289;
    D.Enter(16,D.Frame^);
    Exit;
  B2289:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2299;
    D.Enter(16,D.Frame^);
    Exit;
  B2299:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v2)+18)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := D.Words[D.Check(Int64(v12)+18)];
    v14 := LongInt(Cardinal(v13) shl (2 and 31));
    D.ResultWord(v10);
    D.ResultWord(v14);
    PC := 2320;
    D.Invoke(D.Target(5),20);
    Exit;
  B2320:
    D.ReturnFrame();
    Exit;
  B2321:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2356); goto B2356 end else begin D.Step(2328); goto B2328 end;
  B2328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2350); goto B2350 end else begin D.Step(2333); goto B2333 end;
  B2333:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(7);
    PC := 2346;
    D.Enter(16,D.Frame^);
    Exit;
  B2346:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2349;
    D.Enter(22,v1);
    Exit;
  B2349:
    D.ReturnFrame();
    Exit;
  B2350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2355;
    D.Enter(23,v3);
    Exit;
  B2355:
    D.ReturnFrame();
    Exit;
  B2356:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(2390); goto B2390 end else begin D.Step(2363); goto B2363 end;
  B2363:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2385); goto B2385 end else begin D.Step(2368); goto B2368 end;
  B2368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+18)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(7);
    PC := 2381;
    D.Enter(16,D.Frame^);
    Exit;
  B2381:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2384;
    D.Enter(22,v1);
    Exit;
  B2384:
    D.ReturnFrame();
    Exit;
  B2385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2390;
    D.Enter(23,v3);
    Exit;
  B2390:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2391, B2411, B2412, B2420, B2421, B2427, B2429, B2430, B2433;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2391: goto B2391;
      2411: goto B2411;
      2412: goto B2412;
      2420: goto B2420;
      2421: goto B2421;
      2427: goto B2427;
      2429: goto B2429;
      2430: goto B2430;
      2433: goto B2433;
    else D.Trap('invalid continuation') end;
  B2391:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 63+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := 63+1;
    v9 := D.Reserve(v8);
    D.Words[D.Check(D.Frame^+4)] := v9;
    D.CopyWords(v9,v7,v8);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord(v10 = 2147483520);
    if v11=0 then begin D.Step(2412); goto B2412 end else begin D.Step(2411); goto B2411 end;
  B2411:
    D.ReturnFrame();
    Exit;
  B2412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+22;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2421); goto B2421 end else begin D.Step(2420); goto B2420 end;
  B2420:
    D.ReturnFrame();
    Exit;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2430); goto B2430 end else begin D.Step(2427); goto B2427 end;
  B2427:
    PC := 2429;
    D.Enter(22,D.Frame^);
    Exit;
  B2429:
    D.ReturnFrame();
    Exit;
  B2430:
    D.ResultWord(0);
    PC := 2433;
    D.Enter(23,D.Frame^);
    Exit;
  B2433:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2434, B2450, B2457, B2461, B2469, B2476, B2482, B2489, B2493, B2502, B2507, B2509, B2515, B2522, B2527, B2529, B2531, B2537, B2544, B2549, B2551, B2553;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2434: goto B2434;
      2450: goto B2450;
      2457: goto B2457;
      2461: goto B2461;
      2469: goto B2469;
      2476: goto B2476;
      2482: goto B2482;
      2489: goto B2489;
      2493: goto B2493;
      2502: goto B2502;
      2507: goto B2507;
      2509: goto B2509;
      2515: goto B2515;
      2522: goto B2522;
      2527: goto B2527;
      2529: goto B2529;
      2531: goto B2531;
      2537: goto B2537;
      2544: goto B2544;
      2549: goto B2549;
      2551: goto B2551;
      2553: goto B2553;
    else D.Trap('invalid continuation') end;
  B2434:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(7);
    PC := 2450;
    D.Enter(15,D.Frame^);
    Exit;
  B2450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 64);
    if v3=0 then begin D.Step(2461); goto B2461 end else begin D.Step(2457); goto B2457 end;
  B2457:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 64;
    begin D.Step(2461); goto B2461 end;
  B2461:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2469;
    D.Enter(15,D.Frame^);
    Exit;
  B2469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(2509); goto B2509 end else begin D.Step(2476); goto B2476 end;
  B2476:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2507); goto B2507 end else begin D.Step(2482); goto B2482 end;
  B2482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 64);
    if v3=0 then begin D.Step(2493); goto B2493 end else begin D.Step(2489); goto B2489 end;
  B2489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := 64;
    begin D.Step(2493); goto B2493 end;
  B2493:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 2502;
    D.Enter(15,D.Frame^);
    Exit;
  B2502:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(3)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2507:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2509:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2531); goto B2531 end else begin D.Step(2515); goto B2515 end;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2531); goto B2531 end else begin D.Step(2522); goto B2522 end;
  B2522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2527;
    D.Enter(24,v3);
    Exit;
  B2527:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2553); goto B2553 end else begin D.Step(2529); goto B2529 end;
  B2529:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2531:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2553); goto B2553 end else begin D.Step(2537); goto B2537 end;
  B2537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.CompareText(v1,v3,v4,v5);
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(2553); goto B2553 end else begin D.Step(2544); goto B2544 end;
  B2544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2549;
    D.Enter(24,v3);
    Exit;
  B2549:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2553); goto B2553 end else begin D.Step(2551); goto B2551 end;
  B2551:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2553:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2555, B2570, B2574, B2576, B2578, B2586, B2588, B2591;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2555: goto B2555;
      2570: goto B2570;
      2574: goto B2574;
      2576: goto B2576;
      2578: goto B2578;
      2586: goto B2586;
      2588: goto B2588;
      2591: goto B2591;
    else D.Trap('invalid continuation') end;
  B2555:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 63+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 = 2147483520);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(2574); goto B2574 end end else begin D.Step(2570); goto B2570 end;
  B2570:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(2574); goto B2574 end;
  B2574:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2576); goto B2576 end;
  B2576:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+23;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2588); goto B2588 end else begin D.Step(2586); goto B2586 end;
  B2586:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2588:
    D.ResultWord(0);
    PC := 2591;
    D.Enter(24,D.Frame^);
    Exit;
  B2591:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2592, B2604, B2610, B2615, B2621, B2629, B2630, B2644, B2650, B2655;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2592: goto B2592;
      2604: goto B2604;
      2610: goto B2610;
      2615: goto B2615;
      2621: goto B2621;
      2629: goto B2629;
      2630: goto B2630;
      2644: goto B2644;
      2650: goto B2650;
      2655: goto B2655;
    else D.Trap('invalid continuation') end;
  B2592:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(7);
    PC := 2604;
    D.Enter(15,D.Frame^);
    Exit;
  B2604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2615); goto B2615 end else begin D.Step(2610); goto B2610 end;
  B2610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2615;
    D.Enter(25,v3);
    Exit;
  B2615:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2644); goto B2644 end else begin D.Step(2621); goto B2621 end;
  B2621:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 19999);
    if v3=0 then begin D.Step(2630); goto B2630 end else begin D.Step(2629); goto B2629 end;
  B2629:
    PC := 2630;
    D.Enter(10,D.Frame^);
    Exit;
  B2630:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    if (v4<0) or (v4>19999) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (7));
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(2644); goto B2644 end;
  B2644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2655); goto B2655 end else begin D.Step(2650); goto B2650 end;
  B2650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2655;
    D.Enter(25,v3);
    Exit;
  B2655:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2656, B2683, B2690, B2694, B2701, B2705, B2713, B2721, B2730;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2656: goto B2656;
      2683: goto B2683;
      2690: goto B2690;
      2694: goto B2694;
      2701: goto B2701;
      2705: goto B2705;
      2713: goto B2713;
      2721: goto B2721;
      2730: goto B2730;
    else D.Trap('invalid continuation') end;
  B2656:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>19999) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(7);
    PC := 2683;
    D.Enter(15,D.Frame^);
    Exit;
  B2683:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 > 64);
    if v3=0 then begin D.Step(2694); goto B2694 end else begin D.Step(2690); goto B2690 end;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := 64;
    begin D.Step(2694); goto B2694 end;
  B2694:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 64);
    if v3=0 then begin D.Step(2705); goto B2705 end else begin D.Step(2701); goto B2701 end;
  B2701:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+5)] := 64;
    begin D.Step(2705); goto B2705 end;
  B2705:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2713;
    D.Enter(15,D.Frame^);
    Exit;
  B2713:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2721;
    D.Enter(15,D.Frame^);
    Exit;
  B2721:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2730;
    D.IndirectCall();
    Exit;
  B2730:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2732, B2741, B2745, B2746, B2753, B2757, B2761, B2762, B2772, B2779, B2786;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2732: goto B2732;
      2741: goto B2741;
      2745: goto B2745;
      2746: goto B2746;
      2753: goto B2753;
      2757: goto B2757;
      2761: goto B2761;
      2762: goto B2762;
      2772: goto B2772;
      2779: goto B2779;
      2786: goto B2786;
    else D.Trap('invalid continuation') end;
  B2732:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2746); goto B2746 end else begin D.Step(2741); goto B2741 end;
  B2741:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2745;
    D.Enter(26,v2);
    Exit;
  B2745:
    D.ReturnFrame();
    Exit;
  B2746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(2762); goto B2762 end else begin D.Step(2753); goto B2753 end;
  B2753:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2757;
    D.Enter(26,v2);
    Exit;
  B2757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2761;
    D.Enter(26,v2);
    Exit;
  B2761:
    D.ReturnFrame();
    Exit;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 2772;
    D.Enter(26,v5);
    Exit;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2779;
    D.Enter(27,v4);
    Exit;
  B2779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2786;
    D.Enter(27,v4);
    Exit;
  B2786:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B2787, B2798, B2802, B2804, B2805, B2813, B2818, B2819, B2824, B2829, B2835, B2843;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2787: goto B2787;
      2798: goto B2798;
      2802: goto B2802;
      2804: goto B2804;
      2805: goto B2805;
      2813: goto B2813;
      2818: goto B2818;
      2819: goto B2819;
      2824: goto B2824;
      2829: goto B2829;
      2835: goto B2835;
      2843: goto B2843;
    else D.Trap('invalid continuation') end;
  B2787:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2802); goto B2802 end end else begin D.Step(2798); goto B2798 end;
  B2798:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2805); goto B2805 end else begin D.Step(2804); goto B2804 end;
  B2804:
    D.ReturnFrame();
    Exit;
  B2805:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(20000);
    PC := 2813;
    D.Invoke(D.Target(4),4);
    Exit;
  B2813:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2819); goto B2819 end else begin D.Step(2818); goto B2818 end;
  B2818:
    PC := 2819;
    D.Enter(10,D.Frame^);
    Exit;
  B2819:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.ResultWord(0);
    PC := 2824;
    D.Enter(25,D.Frame^);
    Exit;
  B2824:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2835); goto B2835 end else begin D.Step(2829); goto B2829 end;
  B2829:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2835;
    D.Enter(27,D.Frame^);
    Exit;
  B2835:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(20000);
    PC := 2843;
    D.Invoke(D.Target(4),5);
    Exit;
  B2843:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2844;
  begin
    case PC of
      2844: goto B2844;
    else D.Trap('invalid continuation') end;
  B2844:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2845, B2849, B2864;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2845: goto B2845;
      2849: goto B2849;
      2864: goto B2864;
    else D.Trap('invalid continuation') end;
  B2845:
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 3;
    begin D.Step(2849); goto B2849 end;
  B2849:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(5)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2849); goto B2849 end else begin D.Step(2864); goto B2864 end;
  B2864:
    v1 := D.Token(0,28);
    D.Words[D.Global(2)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    116..134: Routine10;
    135..161: Routine11;
    162..225: Routine12;
    226..260: Routine13;
    263..272: Routine14;
    273..504: Routine1;
    511..620: Routine3;
    621..721: Routine9;
    722..930: Routine2;
    936..1148: Routine15;
    1155..1377: Routine16;
    1394..1562: Routine17;
    1566..1680: Routine19;
    1682..1824: Routine18;
    1826..1954: Routine20;
    1956..1990: Routine4;
    1992..2082: Routine21;
    2083..2116: Routine7;
    2117..2217: Routine22;
    2218..2390: Routine23;
    2391..2433: Routine6;
    2434..2553: Routine24;
    2555..2591: Routine5;
    2592..2655: Routine25;
    2656..2730: Routine26;
    2732..2786: Routine27;
    2787..2843: Routine8;
    2844..2844: Routine28;
    2845..2864: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
