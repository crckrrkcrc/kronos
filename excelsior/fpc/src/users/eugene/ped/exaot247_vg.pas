unit ExAot247_VG;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/VG.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init247(var Image: TCodeModule);
procedure Run247(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init247(var Image: TCodeModule);
  const DataBytes: array[0..191] of Byte = (
    86,71,0,0,162,11,0,0,192,0,0,0,151,0,0,0,180,0,0,0,207,0,0,0,21,1,0,0,42,1,0,0,
    138,1,0,0,40,2,0,0,197,2,0,0,73,3,0,0,203,3,0,0,1,4,0,0,47,5,0,0,92,4,0,0,
    196,5,0,0,50,8,0,0,40,8,0,0,65,8,0,0,119,8,0,0,61,9,0,0,211,8,0,0,94,9,0,0,
    140,0,0,0,146,9,0,0,246,9,0,0,40,10,0,0,8,10,0,0,234,1,0,0,249,1,0,0,135,2,0,0,
    150,2,0,0,14,3,0,0,188,10,0,0,161,11,0,0,14,0,0,0,64,0,0,0,13,0,0,0,64,0,0,0,
    12,0,0,0,64,0,0,0,7,0,0,0,16,0,0,0,6,0,0,0,48,0,0,0,2,0,0,0,24,0,0,0);

  begin with Image do begin
    Name := 'VG'; Path := Name+'.pas';
    Pool := 1; Procs := 35; Code := Procs;
    Multi := 6; Extra := 280;
    Globals := 29; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 7;
    Imports[2].Target := 68;
    Imports[3].Target := 130;
    Imports[4].Target := 36;
    Imports[5].Target := 41;
    Imports[6].Target := 66;
    Imports[7].Target := 43;
    Imports[8].Target := 34;
    Imports[9].Target := 55;
    Imports[10].Target := 246;
  end end;

procedure Run247(var PC: Integer; const D: TDirectContext);
  procedure Routine23;
  label B140;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      140: goto B140;
    else D.Trap('invalid continuation') end;
  B140:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.Graphics(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B151, B157, B160, B163, B166;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      151: goto B151;
      157: goto B157;
      160: goto B160;
      163: goto B163;
      166: goto B166;
    else D.Trap('invalid continuation') end;
  B151:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(160); goto B160 end end else begin D.Step(157); goto B157 end;
  B157:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    begin D.Step(160); goto B160 end;
  B160:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(166); goto B166 end else begin D.Step(163); goto B163 end;
  B163:
    D.Trap('TRAP 74');
    Exit;
  B166:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+2)] := 16;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B180;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      180: goto B180;
    else D.Trap('invalid continuation') end;
  B180:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B192;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B192:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := v4 and (4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (3);
    v8 := v5 or (v7);
    D.Words[D.Check(Int64(v3)+5)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B207, B218, B219, B234, B243, B248, B261, B276;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      207: goto B207;
      218: goto B218;
      219: goto B219;
      234: goto B234;
      243: goto B243;
      248: goto B248;
      261: goto B261;
      276: goto B276;
    else D.Trap('invalid continuation') end;
  B207:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 <= 0);
    if v6=0 then begin D.Step(219); goto B219 end else begin D.Step(218); goto B218 end;
  B218:
    D.ReturnFrame();
    Exit;
  B219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+7)] := v10;
    begin D.Step(234); goto B234 end;
  B234:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(248); goto B248 end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(261); goto B261 end;
  B248:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v7,v8,kdMod);
    D.Words[D.Check(D.Frame^+8)] := v9;
    begin D.Step(261); goto B261 end;
  B261:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (1));
    D.ForwardWords(v2,v3,v6);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := Ord(v7 = v9);
    if v10=0 then begin D.Step(234); goto B234 end else begin D.Step(276); goto B276 end;
  B276:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B277;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      277: goto B277;
    else D.Trap('invalid continuation') end;
  B277:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := v5 and (3);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) - (v12));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v13);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B298, B318, B319, B325, B326, B331, B342, B347, B353, B358, B360, B366, B371, B382, B383;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      298: goto B298;
      318: goto B318;
      319: goto B319;
      325: goto B325;
      326: goto B326;
      331: goto B331;
      342: goto B342;
      347: goto B347;
      353: goto B353;
      358: goto B358;
      360: goto B360;
      366: goto B366;
      371: goto B371;
      382: goto B382;
      383: goto B383;
    else D.Trap('invalid continuation') end;
  B298:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(319); goto B319 end else begin D.Step(318); goto B318 end;
  B318:
    D.ReturnFrame();
    Exit;
  B319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(326); goto B326 end else begin D.Step(325); goto B325 end;
  B325:
    D.ReturnFrame();
    Exit;
  B326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(342); goto B342 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(353); goto B353 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(360); goto B360 end else begin D.Step(358); goto B358 end;
  B358:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(371); goto B371 end else begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(383); goto B383 end else begin D.Step(382); goto B382 end;
  B382:
    D.ReturnFrame();
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B394, B407, B408, B414, B415, B420, B431, B436, B442, B447, B449, B455, B460, B471, B472;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      394: goto B394;
      407: goto B407;
      408: goto B408;
      414: goto B414;
      415: goto B415;
      420: goto B420;
      431: goto B431;
      436: goto B436;
      442: goto B442;
      447: goto B447;
      449: goto B449;
      455: goto B455;
      460: goto B460;
      471: goto B471;
      472: goto B472;
    else D.Trap('invalid continuation') end;
  B394:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(408); goto B408 end else begin D.Step(407); goto B407 end;
  B407:
    D.ReturnFrame();
    Exit;
  B408:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(415); goto B415 end else begin D.Step(414); goto B414 end;
  B414:
    D.ReturnFrame();
    Exit;
  B415:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(431); goto B431 end else begin D.Step(420); goto B420 end;
  B420:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  B431:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(442); goto B442 end else begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(449); goto B449 end else begin D.Step(447); goto B447 end;
  B447:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(449); goto B449 end;
  B449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(460); goto B460 end else begin D.Step(455); goto B455 end;
  B455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(472); goto B472 end else begin D.Step(471); goto B471 end;
  B471:
    D.ReturnFrame();
    Exit;
  B472:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v6) * (v8));
    v10 := LongInt(Int64(v5) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Global(13)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.Graphics(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B490;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      490: goto B490;
    else D.Trap('invalid continuation') end;
  B490:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (3);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.Graphics(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B505, B539, B540, B551;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      505: goto B505;
      539: goto B539;
      540: goto B540;
      551: goto B551;
    else D.Trap('invalid continuation') end;
  B505:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.Graphics(4);
    v16 := D.Argument();
    v17 := Ord(v16=0);
    if v17=0 then begin D.Step(540); goto B540 end else begin D.Step(539); goto B539 end;
  B539:
    D.ReturnFrame();
    Exit;
  B540:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 551;
    D.Enter(28,v9);
    Exit;
  B551:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B552, B566, B571, B572, B577, B582, B583, B600, B612, B620, B628, B634, B635, B644;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      552: goto B552;
      566: goto B566;
      571: goto B571;
      572: goto B572;
      577: goto B577;
      582: goto B582;
      583: goto B583;
      600: goto B600;
      612: goto B612;
      620: goto B620;
      628: goto B628;
      634: goto B634;
      635: goto B635;
      644: goto B644;
    else D.Trap('invalid continuation') end;
  B552:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(572); goto B572 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 571;
    D.Enter(6,D.Frame^);
    Exit;
  B571:
    D.ReturnFrame();
    Exit;
  B572:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(583); goto B583 end else begin D.Step(577); goto B577 end;
  B577:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 582;
    D.Enter(7,D.Frame^);
    Exit;
  B582:
    D.ReturnFrame();
    Exit;
  B583:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(612); goto B612 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(612); goto B612 end;
  B612:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(635); goto B635 end else begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(635); goto B635 end else begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 634;
    D.Enter(28,D.Frame^);
    Exit;
  B634:
    D.ReturnFrame();
    Exit;
  B635:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 644;
    D.Enter(29,D.Frame^);
    Exit;
  B644:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B647;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      647: goto B647;
    else D.Trap('invalid continuation') end;
  B647:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (3);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.Graphics(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B662, B696, B697, B708;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      662: goto B662;
      696: goto B696;
      697: goto B697;
      708: goto B708;
    else D.Trap('invalid continuation') end;
  B662:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.Graphics(4);
    v16 := D.Argument();
    v17 := Ord(v16=0);
    if v17=0 then begin D.Step(697); goto B697 end else begin D.Step(696); goto B696 end;
  B696:
    D.ReturnFrame();
    Exit;
  B697:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 708;
    D.Enter(30,v9);
    Exit;
  B708:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B709, B735, B747, B755, B763, B769, B770, B779;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      709: goto B709;
      735: goto B735;
      747: goto B747;
      755: goto B755;
      763: goto B763;
      769: goto B769;
      770: goto B770;
      779: goto B779;
    else D.Trap('invalid continuation') end;
  B709:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := Ord(v13 < v14);
    if v15=0 then begin D.Step(747); goto B747 end else begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(770); goto B770 end else begin D.Step(755); goto B755 end;
  B755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(770); goto B770 end else begin D.Step(763); goto B763 end;
  B763:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 769;
    D.Enter(30,D.Frame^);
    Exit;
  B769:
    D.ReturnFrame();
    Exit;
  B770:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 779;
    D.Enter(31,D.Frame^);
    Exit;
  B779:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B782, B819, B840;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      782: goto B782;
      819: goto B819;
      840: goto B840;
    else D.Trap('invalid continuation') end;
  B782:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := v5 and (31);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) + (v14));
    D.Words[D.Check(D.Frame^+8)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := LongInt(Int64(v18) + (1));
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v15) + (v21));
    D.Words[D.Check(D.Frame^+9)] := v22;
    begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Global(13)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.Graphics(2);
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := Ord(v12 >= v13);
    if v14=0 then begin D.Step(819); goto B819 end else begin D.Step(840); goto B840 end;
  B840:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B841, B851, B854, B856, B862, B866, B868, B869, B874, B877, B879, B885, B889, B891, B892, B897, B903, B908, B914, B919, B921, B927, B932, B938, B943, B948, B950, B970;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      841: goto B841;
      851: goto B851;
      854: goto B854;
      856: goto B856;
      862: goto B862;
      866: goto B866;
      868: goto B868;
      869: goto B869;
      874: goto B874;
      877: goto B877;
      879: goto B879;
      885: goto B885;
      889: goto B889;
      891: goto B891;
      892: goto B892;
      897: goto B897;
      903: goto B903;
      908: goto B908;
      914: goto B914;
      919: goto B919;
      921: goto B921;
      927: goto B927;
      932: goto B932;
      938: goto B938;
      943: goto B943;
      948: goto B948;
      950: goto B950;
      970: goto B970;
    else D.Trap('invalid continuation') end;
  B841:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(854); goto B854 end end else begin D.Step(851); goto B851 end;
  B851:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(866); goto B866 end end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(869); goto B869 end else begin D.Step(862); goto B862 end;
  B862:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(866); goto B866 end;
  B866:
    v1 := D.Argument();
    if v1=0 then begin D.Step(869); goto B869 end else begin D.Step(868); goto B868 end;
  B868:
    D.ReturnFrame();
    Exit;
  B869:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(877); goto B877 end end else begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(889); goto B889 end end else begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(892); goto B892 end else begin D.Step(885); goto B885 end;
  B885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Argument();
    if v1=0 then begin D.Step(892); goto B892 end else begin D.Step(891); goto B891 end;
  B891:
    D.ReturnFrame();
    Exit;
  B892:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(903); goto B903 end else begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(914); goto B914 end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(921); goto B921 end else begin D.Step(919); goto B919 end;
  B919:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(932); goto B932 end else begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(932); goto B932 end;
  B932:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(943); goto B943 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(950); goto B950 end else begin D.Step(948); goto B948 end;
  B948:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 970;
    D.Enter(32,D.Frame^);
    Exit;
  B970:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B971, B977, B982, B987, B996, B1005, B1006, B1015, B1024;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      971: goto B971;
      977: goto B977;
      982: goto B982;
      987: goto B987;
      996: goto B996;
      1005: goto B1005;
      1006: goto B1006;
      1015: goto B1015;
      1024: goto B1024;
    else D.Trap('invalid continuation') end;
  B971:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 977;
    D.Enter(7,D.Frame^);
    Exit;
  B977:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 982;
    D.Enter(7,D.Frame^);
    Exit;
  B982:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1006); goto B1006 end else begin D.Step(987); goto B987 end;
  B987:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 996;
    D.Enter(6,D.Frame^);
    Exit;
  B996:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1005;
    D.Enter(6,D.Frame^);
    Exit;
  B1005:
    D.ReturnFrame();
    Exit;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1015;
    D.Enter(6,D.Frame^);
    Exit;
  B1015:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1024;
    D.Enter(6,D.Frame^);
    Exit;
  B1024:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1025, B1038, B1045, B1053, B1059, B1061, B1062, B1074, B1085, B1098, B1115;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1025: goto B1025;
      1038: goto B1038;
      1045: goto B1045;
      1053: goto B1053;
      1059: goto B1059;
      1061: goto B1061;
      1062: goto B1062;
      1074: goto B1074;
      1085: goto B1085;
      1098: goto B1098;
      1115: goto B1115;
    else D.Trap('invalid continuation') end;
  B1025:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1059); goto B1059 end end else begin D.Step(1038); goto B1038 end;
  B1038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1059); goto B1059 end end else begin D.Step(1045); goto B1045 end;
  B1045:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1059); goto B1059 end end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1062); goto B1062 end else begin D.Step(1061); goto B1061 end;
  B1061:
    D.ReturnFrame();
    Exit;
  B1062:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 < 1);
    if v7=0 then begin D.Step(1085); goto B1085 end else begin D.Step(1074); goto B1074 end;
  B1074:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(Int64(v4)+2)] := v6;
    begin D.Step(1098); goto B1098 end;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(6);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(v9 > v11);
    if v12=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1115); goto B1115 end;
  B1115:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1116, B1131, B1139, B1149, B1157, B1159, B1160, B1191, B1205, B1309, B1326;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63: LongInt;
  begin
    case PC of
      1116: goto B1116;
      1131: goto B1131;
      1139: goto B1139;
      1149: goto B1149;
      1157: goto B1157;
      1159: goto B1159;
      1160: goto B1160;
      1191: goto B1191;
      1205: goto B1205;
      1309: goto B1309;
      1326: goto B1326;
    else D.Trap('invalid continuation') end;
  B1116:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(19);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1157); goto B1157 end end else begin D.Step(1131); goto B1131 end;
  B1131:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1157); goto B1157 end end else begin D.Step(1139); goto B1139 end;
  B1139:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1157); goto B1157 end end else begin D.Step(1149); goto B1149 end;
  B1149:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(1157); goto B1157 end;
  B1157:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1160); goto B1160 end else begin D.Step(1159); goto B1159 end;
  B1159:
    D.ReturnFrame();
    Exit;
  B1160:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^-1)] := v5;
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^-3)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := Ord(v16 < 1);
    if v17=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    D.Graphics(1);
    begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^-2)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(Int64(v5)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(Int64(v11)+3)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^-1)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(Int64(v15)+5)] := v18;
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v19)+1)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+7)] := v22;
    v23 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v23)+8)] := 0;
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := SarLongInt(v25,1 and 31);
    D.Words[D.Check(Int64(v24)+9)] := v26;
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v27)+6)] := v28;
    v29 := D.Words[D.Check(D.Frame^+10)];
    v30 := D.Words[D.Check(Int64(v29)+7)];
    v31 := D.Words[D.Check(D.Frame^+10)];
    v32 := D.Words[D.Check(Int64(v31)+3)];
    v33 := LongInt(Int64(v30) * (v32));
    D.Words[D.Check(Int64(v29)+10)] := v33;
    v34 := D.Words[D.Check(D.Frame^+10)];
    v35 := D.Words[D.Check(Int64(v34)+7)];
    v36 := D.Words[D.Check(D.Frame^+10)];
    v37 := D.Words[D.Check(Int64(v36)+2)];
    v38 := LongInt(Int64(v35) * (v37));
    D.Words[D.Check(Int64(v34)+11)] := v38;
    v39 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v39)+14)] := 0;
    v40 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v40)+15)] := 0;
    v41 := D.Words[D.Check(D.Frame^+10)];
    v42 := D.Words[D.Check(Int64(v41)+7)];
    v43 := D.Words[D.Check(D.Frame^+10)];
    v44 := D.Words[D.Check(Int64(v43)+5)];
    v45 := LongInt(Int64(v42) * (v44));
    D.Words[D.Check(Int64(v41)+12)] := v45;
    v46 := D.Words[D.Check(D.Frame^+10)];
    v47 := D.Words[D.Check(Int64(v46)+7)];
    v48 := D.Words[D.Check(D.Frame^+10)];
    v49 := D.Words[D.Check(Int64(v48)+4)];
    v50 := LongInt(Int64(v47) * (v49));
    D.Words[D.Check(Int64(v46)+13)] := v50;
    v51 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v51)+16)] := 0;
    v52 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v52)+17)] := 0;
    v53 := D.Words[D.Check(D.Frame^+10)];
    v54 := D.Words[D.Check(Int64(v53)+5)];
    v55 := D.Words[D.Check(D.Frame^+10)];
    v56 := D.Words[D.Check(Int64(v55)+2)];
    v57 := LongInt(Int64(v54) * (v56));
    v58 := D.Words[D.Check(D.Frame^+10)];
    v59 := D.Words[D.Check(Int64(v58)+4)];
    v60 := D.Words[D.Check(D.Frame^+10)];
    v61 := D.Words[D.Check(Int64(v60)+3)];
    v62 := LongInt(Int64(v59) * (v61));
    v63 := Ord(v57 >= v62);
    D.Words[D.Check(Int64(v53)+18)] := v63;
    begin D.Step(1309); goto B1309 end;
  B1309:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := v2 and (3);
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.Graphics(7);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := Ord(v7 > v9);
    if v10=0 then begin D.Step(1309); goto B1309 end else begin D.Step(1326); goto B1326 end;
  B1326:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1327, B1340, B1347, B1355, B1361, B1363, B1364, B1391, B1408, B1422, B1426, B1433, B1440, B1454, B1468, B1475;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1327: goto B1327;
      1340: goto B1340;
      1347: goto B1347;
      1355: goto B1355;
      1361: goto B1361;
      1363: goto B1363;
      1364: goto B1364;
      1391: goto B1391;
      1408: goto B1408;
      1422: goto B1422;
      1426: goto B1426;
      1433: goto B1433;
      1440: goto B1440;
      1454: goto B1454;
      1468: goto B1468;
      1475: goto B1475;
    else D.Trap('invalid continuation') end;
  B1327:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1361); goto B1361 end end else begin D.Step(1340); goto B1340 end;
  B1340:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1361); goto B1361 end end else begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1361); goto B1361 end end else begin D.Step(1355); goto B1355 end;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1364); goto B1364 end else begin D.Step(1363); goto B1363 end;
  B1363:
    D.ReturnFrame();
    Exit;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := 0;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := LongInt(Int64(v16) + (v18));
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v15);
    D.ResultWord(v19);
    PC := 1391;
    D.Enter(7,D.Frame^);
    Exit;
  B1391:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.Graphics(9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v11) + (v13));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v14);
    PC := 1408;
    D.Enter(7,D.Frame^);
    Exit;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 1422;
    D.Enter(7,D.Frame^);
    Exit;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1433); goto B1433 end;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1440); goto B1440 end;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 1454;
    D.Enter(7,D.Frame^);
    Exit;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+4)];
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 1468;
    D.Enter(7,D.Frame^);
    Exit;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1391); goto B1391 end else begin D.Step(1475); goto B1475 end;
  B1475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1476, B1490, B1504, B1509, B1523, B1542, B1554, B1559, B1563, B1565, B1602, B1616, B1622, B1628, B1639, B1642, B1649, B1660, B1669, B1706, B1720, B1726, B1732, B1743, B1746, B1753, B1764, B1773, B1779, B1782, B1788, B1791, B1800, B1807, B1813, B1816, B1822, B1827, B1832, B1833, B1838, B1875, B1889, B1895, B1901, B1912, B1915, B1922, B1933, B1942, B1948, B1953, B1990, B2004, B2010, B2016, B2027, B2030, B2037, B2048, B2057, B2063, B2066, B2081, B2087;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1476: goto B1476;
      1490: goto B1490;
      1504: goto B1504;
      1509: goto B1509;
      1523: goto B1523;
      1542: goto B1542;
      1554: goto B1554;
      1559: goto B1559;
      1563: goto B1563;
      1565: goto B1565;
      1602: goto B1602;
      1616: goto B1616;
      1622: goto B1622;
      1628: goto B1628;
      1639: goto B1639;
      1642: goto B1642;
      1649: goto B1649;
      1660: goto B1660;
      1669: goto B1669;
      1706: goto B1706;
      1720: goto B1720;
      1726: goto B1726;
      1732: goto B1732;
      1743: goto B1743;
      1746: goto B1746;
      1753: goto B1753;
      1764: goto B1764;
      1773: goto B1773;
      1779: goto B1779;
      1782: goto B1782;
      1788: goto B1788;
      1791: goto B1791;
      1800: goto B1800;
      1807: goto B1807;
      1813: goto B1813;
      1816: goto B1816;
      1822: goto B1822;
      1827: goto B1827;
      1832: goto B1832;
      1833: goto B1833;
      1838: goto B1838;
      1875: goto B1875;
      1889: goto B1889;
      1895: goto B1895;
      1901: goto B1901;
      1912: goto B1912;
      1915: goto B1915;
      1922: goto B1922;
      1933: goto B1933;
      1942: goto B1942;
      1948: goto B1948;
      1953: goto B1953;
      1990: goto B1990;
      2004: goto B2004;
      2010: goto B2010;
      2016: goto B2016;
      2027: goto B2027;
      2030: goto B2030;
      2037: goto B2037;
      2048: goto B2048;
      2057: goto B2057;
      2063: goto B2063;
      2066: goto B2066;
      2081: goto B2081;
      2087: goto B2087;
    else D.Trap('invalid continuation') end;
  B1476:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(1504); goto B1504 end else begin D.Step(1490); goto B1490 end;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^-1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1504); goto B1504 end;
  B1504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1523); goto B1523 end else begin D.Step(1509); goto B1509 end;
  B1509:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^-1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := Ord(v7 > v14);
    if v15=0 then begin D.Step(1554); goto B1554 end else begin D.Step(1542); goto B1542 end;
  B1542:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1554); goto B1554 end;
  B1554:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1563); goto B1563 end else begin D.Step(1559); goto B1559 end;
  B1559:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1565); goto B1565 end;
  B1563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1565); goto B1565 end;
  B1565:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(Int64(v11)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(Int64(v15)+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    v21 := Ord(v20 < 0);
    if v21=0 then begin D.Step(1616); goto B1616 end else begin D.Step(1602); goto B1602 end;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 1;
    begin D.Step(1622); goto B1622 end;
  B1616:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 0;
    begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1639); goto B1639 end else begin D.Step(1628); goto B1628 end;
  B1628:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(1642); goto B1642 end;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(1642); goto B1642 end;
  B1642:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1660); goto B1660 end else begin D.Step(1649); goto B1649 end;
  B1649:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1669); goto B1669 end;
  B1660:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(Int64(v11)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(Int64(v15)+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    v21 := Ord(v20 < 0);
    if v21=0 then begin D.Step(1720); goto B1720 end else begin D.Step(1706); goto B1706 end;
  B1706:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 0;
    begin D.Step(1726); goto B1726 end;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 1;
    begin D.Step(1726); goto B1726 end;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1743); goto B1743 end else begin D.Step(1732); goto B1732 end;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(1746); goto B1746 end;
  B1743:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(1746); goto B1746 end;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1753); goto B1753 end;
  B1753:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1773); goto B1773 end;
  B1764:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1773); goto B1773 end;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1779); goto B1779 end;
  B1779:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(1782); goto B1782 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1788); goto B1788 end;
  B1788:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(1791); goto B1791 end;
  B1791:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1800;
    D.Enter(7,D.Frame^);
    Exit;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 = v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1827); goto B1827 end else begin D.Step(1807); goto B1807 end;
  B1807:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1816); goto B1816 end else begin D.Step(1813); goto B1813 end;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(1816); goto B1816 end;
  B1816:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1822); goto B1822 end;
  B1822:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(1773); goto B1773 end;
  B1827:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1833); goto B1833 end else begin D.Step(1832); goto B1832 end;
  B1832:
    D.ReturnFrame();
    Exit;
  B1833:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1953); goto B1953 end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(Int64(v12)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(Int64(v16)+6)] := v19;
    v20 := D.Words[D.Check(D.Frame^+14)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := Ord(v21 < 0);
    if v22=0 then begin D.Step(1889); goto B1889 end else begin D.Step(1875); goto B1875 end;
  B1875:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 1;
    begin D.Step(1895); goto B1895 end;
  B1889:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 0;
    begin D.Step(1895); goto B1895 end;
  B1895:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1912); goto B1912 end else begin D.Step(1901); goto B1901 end;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(1915); goto B1915 end;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(1933); goto B1933 end else begin D.Step(1922); goto B1922 end;
  B1922:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1942); goto B1942 end;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(1942); goto B1942 end;
  B1942:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2066); goto B2066 end else begin D.Step(1948); goto B1948 end;
  B1948:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(2066); goto B2066 end;
  B1953:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v6)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v13) - (v14));
    D.Words[D.Check(Int64(v12)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(Int64(v16)+6)] := v19;
    v20 := D.Words[D.Check(D.Frame^+14)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := Ord(v21 < 0);
    if v22=0 then begin D.Step(2004); goto B2004 end else begin D.Step(1990); goto B1990 end;
  B1990:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v6)+11)] := 0;
    begin D.Step(2010); goto B2010 end;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+7)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+11)] := 1;
    begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2027); goto B2027 end else begin D.Step(2016); goto B2016 end;
  B2016:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+8)] := v5;
    begin D.Step(2030); goto B2030 end;
  B2027:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+8)] := 1;
    begin D.Step(2030); goto B2030 end;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(2048); goto B2048 end else begin D.Step(2037); goto B2037 end;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(2057); goto B2057 end;
  B2048:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(Int64(v2)+2)] := v4;
    begin D.Step(2057); goto B2057 end;
  B2057:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(2066); goto B2066 end else begin D.Step(2063); goto B2063 end;
  B2063:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.Graphics(8);
    begin D.Step(2066); goto B2066 end;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.Graphics(8);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.Graphics(8);
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2081;
    D.Enter(7,D.Frame^);
    Exit;
  B2081:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2066); goto B2066 end else begin D.Step(2087); goto B2087 end;
  B2087:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2088;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2088: goto B2088;
    else D.Trap('invalid continuation') end;
  B2088:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Global(3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Global(4)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2098;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2098: goto B2098;
    else D.Trap('invalid continuation') end;
  B2098:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := v4 and not (4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (4);
    v8 := v5 or (v7);
    D.Words[D.Check(Int64(v3)+5)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2113, B2153, B2154;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      2113: goto B2113;
      2153: goto B2153;
      2154: goto B2154;
    else D.Trap('invalid continuation') end;
  B2113:
    D.SaveValues();
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Global(4)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    v14 := LongInt(Int64(v9) - (v13));
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Global(15)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := LongInt(Int64(v18) - (v20));
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := D.Words[D.Global(4)];
    v25 := LongInt(Int64(v23) - (v24));
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v21);
    D.ResultWord(v25);
    D.Graphics(0);
    v26 := D.Argument();
    v27 := Ord(v26=0);
    if v27=0 then begin D.Step(2154); goto B2154 end else begin D.Step(2153); goto B2153 end;
  B2153:
    D.ReturnFrame();
    Exit;
  B2154:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(3);
    v8 := D.Words[D.Global(15)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2167, B2200, B2201, B2207, B2212, B2217, B2231, B2240, B2255;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2167: goto B2167;
      2200: goto B2200;
      2201: goto B2201;
      2207: goto B2207;
      2212: goto B2212;
      2217: goto B2217;
      2231: goto B2231;
      2240: goto B2240;
      2255: goto B2255;
    else D.Trap('invalid continuation') end;
  B2167:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    v10 := LongInt(Int64(v5) - (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Global(3)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := Ord((v19>=0) and (v19<=v20));
    v22 := Ord(v21=0);
    if v22=0 then begin D.Step(2201); goto B2201 end else begin D.Step(2200); goto B2200 end;
  B2200:
    D.ReturnFrame();
    Exit;
  B2201:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(2207); goto B2207 end;
  B2207:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2255); goto B2255 end else begin D.Step(2212); goto B2212 end;
  B2212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2255); goto B2255 end else begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.Graphics(0);
    v9 := D.Argument();
    if v9=0 then begin D.Step(2240); goto B2240 end else begin D.Step(2231); goto B2231 end;
  B2231:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(3);
    begin D.Step(2240); goto B2240 end;
  B2240:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    begin D.Step(2207); goto B2207 end;
  B2255:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2259, B2295, B2296, B2305, B2310, B2315, B2335, B2346, B2361;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2259: goto B2259;
      2295: goto B2295;
      2296: goto B2296;
      2305: goto B2305;
      2310: goto B2310;
      2315: goto B2315;
      2335: goto B2335;
      2346: goto B2346;
      2361: goto B2361;
    else D.Trap('invalid continuation') end;
  B2259:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := LongInt(Int64(v3) - (v7));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := D.Words[D.Check(D.Frame^-3)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.Words[D.Global(3)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(D.Frame^-1)];
    v16 := LongInt(Int64(v14) - (v15));
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v16) - (v17));
    D.Words[D.Check(D.Frame^+12)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+12)];
    v21 := Ord((v19>=0) and (v19<=v20));
    v22 := Ord(v21=0);
    if v22=0 then begin D.Step(2296); goto B2296 end else begin D.Step(2295); goto B2295 end;
  B2295:
    D.ReturnFrame();
    Exit;
  B2296:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+13)] := v5;
    begin D.Step(2305); goto B2305 end;
  B2305:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2361); goto B2361 end else begin D.Step(2310); goto B2310 end;
  B2310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2361); goto B2361 end else begin D.Step(2315); goto B2315 end;
  B2315:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.Graphics(0);
    v13 := D.Argument();
    if v13=0 then begin D.Step(2346); goto B2346 end else begin D.Step(2335); goto B2335 end;
  B2335:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(3);
    begin D.Step(2346); goto B2346 end;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    begin D.Step(2305); goto B2305 end;
  B2361:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2365, B2385, B2397;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2365: goto B2365;
      2385: goto B2385;
      2397: goto B2397;
    else D.Trap('invalid continuation') end;
  B2365:
    D.SaveValues();
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2385;
    D.Invoke(D.Target(3),4);
    Exit;
  B2385:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 2397;
    D.Enter(19,D.Frame^);
    Exit;
  B2397:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2398, B2418, B2447;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2398: goto B2398;
      2418: goto B2418;
      2447: goto B2447;
    else D.Trap('invalid continuation') end;
  B2398:
    D.SaveValues();
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2418;
    D.Invoke(D.Target(3),4);
    Exit;
  B2418:
    D.Release(2);
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^-6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(255);
    PC := 2447;
    D.Enter(21,D.Frame^);
    Exit;
  B2447:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2450, B2461, B2524, B2527, B2531, B2538, B2544;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      2450: goto B2450;
      2461: goto B2461;
      2524: goto B2524;
      2527: goto B2527;
      2531: goto B2531;
      2538: goto B2538;
      2544: goto B2544;
    else D.Trap('invalid continuation') end;
  B2450:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 15;
    begin D.Step(2461); goto B2461 end;
  B2461:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and (15);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := v7 and (15);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := v10 and (15);
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Global(7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v12)+(v13))];
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Global(7)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v15)+(v16))];
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := D.Words[D.Global(7)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    if (v19<0) or (v19>15) then D.Trap('range');
    v20 := D.Words[D.Check(Int64(v18)+(v19))];
    D.Words[D.Check(D.Frame^+8)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    if (v22<0) or (v22>15) then D.Trap('range');
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := LongInt(Cardinal(v24) shl (4 and 31));
    v26 := LongInt(Int64(v23) + (v25));
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := LongInt(Cardinal(v27) shl (8 and 31));
    v29 := LongInt(Int64(v26) + (v28));
    D.Words[D.Check(Int64(v21)+(v22))] := v29;
    v30 := D.Words[D.Check(D.Frame^+9)];
    v31 := LongInt(Int64(v30) + (1));
    D.Words[D.Check(D.Frame^+9)] := v31;
    v32 := D.Words[D.Check(D.Frame^+11)];
    v33 := Ord(v31 > v32);
    if v33=0 then begin D.Step(2461); goto B2461 end else begin D.Step(2524); goto B2524 end;
  B2524:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2544); goto B2544 end else begin D.Step(2527); goto B2527 end;
  B2527:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2544); goto B2544 end else begin D.Step(2531); goto B2531 end;
  B2531:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2531); goto B2531 end else begin D.Step(2538); goto B2538 end;
  B2538:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(2538); goto B2538 end else begin D.Step(2544); goto B2544 end;
  B2544:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v1,v2,16);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2550;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2550: goto B2550;
    else D.Trap('invalid continuation') end;
  B2550:
    D.SaveValues();
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2568, B2574, B2577, B2578, B2582, B2599;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2568: goto B2568;
      2574: goto B2574;
      2577: goto B2577;
      2578: goto B2578;
      2582: goto B2582;
      2599: goto B2599;
    else D.Trap('invalid continuation') end;
  B2568:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(2578); goto B2578 end else begin D.Step(2574); goto B2574 end;
  B2574:
    D.ResultWord(1);
    PC := 2577;
    D.Enter(24,D.Frame^);
    Exit;
  B2577:
    D.ReturnFrame();
    Exit;
  B2578:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(2582); goto B2582 end;
  B2582:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 4095;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2582); goto B2582 end else begin D.Step(2599); goto B2599 end;
  B2599:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2600, B2654, B2660, B2666, B2672, B2678, B2684, B2690, B2696, B2702, B2708, B2714, B2720, B2726, B2732, B2738, B2744, B2747;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2600: goto B2600;
      2654: goto B2654;
      2660: goto B2660;
      2666: goto B2666;
      2672: goto B2672;
      2678: goto B2678;
      2684: goto B2684;
      2690: goto B2690;
      2696: goto B2696;
      2702: goto B2702;
      2708: goto B2708;
      2714: goto B2714;
      2720: goto B2720;
      2726: goto B2726;
      2732: goto B2732;
      2738: goto B2738;
      2744: goto B2744;
      2747: goto B2747;
    else D.Trap('invalid continuation') end;
  B2600:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v2)+1)] := 7;
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v3)+2)] := 11;
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+3)] := 3;
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+4)] := 13;
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v6)+5)] := 5;
    v7 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v7)+6)] := 9;
    v8 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v8)+7)] := 1;
    v9 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v9)+8)] := 14;
    v10 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v10)+9)] := 6;
    v11 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v11)+10)] := 10;
    v12 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v12)+11)] := 2;
    v13 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v13)+12)] := 12;
    v14 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v14)+13)] := 4;
    v15 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v15)+14)] := 8;
    v16 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v16)+15)] := 0;
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2654;
    D.Enter(25,D.Frame^);
    Exit;
  B2654:
    D.ResultWord(1);
    D.ResultWord(14);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2660;
    D.Enter(25,D.Frame^);
    Exit;
  B2660:
    D.ResultWord(2);
    D.ResultWord(13);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 2666;
    D.Enter(25,D.Frame^);
    Exit;
  B2666:
    D.ResultWord(3);
    D.ResultWord(12);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 2672;
    D.Enter(25,D.Frame^);
    Exit;
  B2672:
    D.ResultWord(4);
    D.ResultWord(11);
    D.ResultWord(8);
    D.ResultWord(0);
    PC := 2678;
    D.Enter(25,D.Frame^);
    Exit;
  B2678:
    D.ResultWord(5);
    D.ResultWord(11);
    D.ResultWord(10);
    D.ResultWord(0);
    PC := 2684;
    D.Enter(25,D.Frame^);
    Exit;
  B2684:
    D.ResultWord(6);
    D.ResultWord(3);
    D.ResultWord(10);
    D.ResultWord(0);
    PC := 2690;
    D.Enter(25,D.Frame^);
    Exit;
  B2690:
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(14);
    D.ResultWord(0);
    PC := 2696;
    D.Enter(25,D.Frame^);
    Exit;
  B2696:
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(10);
    D.ResultWord(7);
    PC := 2702;
    D.Enter(25,D.Frame^);
    Exit;
  B2702:
    D.ResultWord(9);
    D.ResultWord(0);
    D.ResultWord(7);
    D.ResultWord(10);
    PC := 2708;
    D.Enter(25,D.Frame^);
    Exit;
  B2708:
    D.ResultWord(10);
    D.ResultWord(0);
    D.ResultWord(4);
    D.ResultWord(11);
    PC := 2714;
    D.Enter(25,D.Frame^);
    Exit;
  B2714:
    D.ResultWord(11);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(14);
    PC := 2720;
    D.Enter(25,D.Frame^);
    Exit;
  B2720:
    D.ResultWord(12);
    D.ResultWord(7);
    D.ResultWord(0);
    D.ResultWord(10);
    PC := 2726;
    D.Enter(25,D.Frame^);
    Exit;
  B2726:
    D.ResultWord(13);
    D.ResultWord(9);
    D.ResultWord(7);
    D.ResultWord(9);
    PC := 2732;
    D.Enter(25,D.Frame^);
    Exit;
  B2732:
    D.ResultWord(14);
    D.ResultWord(8);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 2738;
    D.Enter(25,D.Frame^);
    Exit;
  B2738:
    D.ResultWord(15);
    D.ResultWord(9);
    D.ResultWord(9);
    D.ResultWord(9);
    PC := 2744;
    D.Enter(25,D.Frame^);
    Exit;
  B2744:
    D.ResultWord(1);
    PC := 2747;
    D.Enter(24,D.Frame^);
    Exit;
  B2747:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2748, B2754, B2755, B2762, B2766, B2772, B2774, B2778, B2786, B2790, B2796, B2800, B2806, B2808, B2812, B2820, B2824, B2826, B2828, B2837, B2852, B2867, B2882, B2886, B2921, B2926, B2931, B2947, B2952, B2969;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2748: goto B2748;
      2754: goto B2754;
      2755: goto B2755;
      2762: goto B2762;
      2766: goto B2766;
      2772: goto B2772;
      2774: goto B2774;
      2778: goto B2778;
      2786: goto B2786;
      2790: goto B2790;
      2796: goto B2796;
      2800: goto B2800;
      2806: goto B2806;
      2808: goto B2808;
      2812: goto B2812;
      2820: goto B2820;
      2824: goto B2824;
      2826: goto B2826;
      2828: goto B2828;
      2837: goto B2837;
      2852: goto B2852;
      2867: goto B2867;
      2882: goto B2882;
      2886: goto B2886;
      2921: goto B2921;
      2926: goto B2926;
      2931: goto B2931;
      2947: goto B2947;
      2952: goto B2952;
      2969: goto B2969;
    else D.Trap('invalid continuation') end;
  B2748:
    D.Reserve(2);
    D.ResultWord(2);
    PC := 2754;
    D.Invoke(D.Target(4),5);
    Exit;
  B2754:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(2755); goto B2755 end;
  B2755:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2772); goto B2772 end end else begin D.Step(2762); goto B2762 end;
  B2762:
    D.ResultWord(2);
    PC := 2766;
    D.Invoke(D.Target(4),5);
    Exit;
  B2766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := Ord(v3 > 1000);
    D.ResultWord(v4);
    begin D.Step(2772); goto B2772 end;
  B2772:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2755); goto B2755 end else begin D.Step(2774); goto B2774 end;
  B2774:
    D.ResultWord(2);
    PC := 2778;
    D.Invoke(D.Target(4),5);
    Exit;
  B2778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := Ord(v3 > 1000);
    if v4=0 then begin D.Step(2790); goto B2790 end else begin D.Step(2786); goto B2786 end;
  B2786:
    D.Words[D.Global(11)] := 1;
    begin D.Step(2826); goto B2826 end;
  B2790:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2806); goto B2806 end end else begin D.Step(2796); goto B2796 end;
  B2796:
    D.ResultWord(2);
    PC := 2800;
    D.Invoke(D.Target(4),5);
    Exit;
  B2800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := Ord(v3 > 1000);
    D.ResultWord(v4);
    begin D.Step(2806); goto B2806 end;
  B2806:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2790); goto B2790 end else begin D.Step(2808); goto B2808 end;
  B2808:
    D.ResultWord(2);
    PC := 2812;
    D.Invoke(D.Target(4),5);
    Exit;
  B2812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := Ord(v3 > 1000);
    if v4=0 then begin D.Step(2824); goto B2824 end else begin D.Step(2820); goto B2820 end;
  B2820:
    D.Words[D.Global(11)] := 1;
    begin D.Step(2826); goto B2826 end;
  B2824:
    D.Words[D.Global(11)] := 0;
    begin D.Step(2826); goto B2826 end;
  B2826:
    PC := 2828;
    D.Enter(26,D.Frame^);
    Exit;
  B2828:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(480);
    D.ResultWord(360);
    D.ResultWord(v2);
    PC := 2837;
    D.Enter(2,D.Frame^);
    Exit;
  B2837:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (8192));
    D.ResultWord(v2);
    D.ResultWord(480);
    D.ResultWord(360);
    D.ResultWord(v4);
    PC := 2852;
    D.Enter(2,D.Frame^);
    Exit;
  B2852:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (16384));
    D.ResultWord(v2);
    D.ResultWord(480);
    D.ResultWord(360);
    D.ResultWord(v4);
    PC := 2867;
    D.Enter(2,D.Frame^);
    Exit;
  B2867:
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(Int64(v1)+18);
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (24576));
    D.ResultWord(v2);
    D.ResultWord(480);
    D.ResultWord(360);
    D.ResultWord(v4);
    PC := 2882;
    D.Enter(2,D.Frame^);
    Exit;
  B2882:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(2886); goto B2886 end;
  B2886:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    D.Words[D.Check(Int64(v3)+2)] := 16;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*6);
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>3) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*6);
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(2886); goto B2886 end else begin D.Step(2921); goto B2921 end;
  B2921:
    v1 := D.ExternalWord(D.Target(1),2);
    D.ResultWord(v1);
    PC := 2926;
    D.Enter(17,D.Frame^);
    Exit;
  B2926:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 63;
    begin D.Step(2931); goto B2931 end;
  B2931:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2931); goto B2931 end else begin D.Step(2947); goto B2947 end;
  B2947:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 63;
    begin D.Step(2952); goto B2952 end;
  B2952:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2952); goto B2952 end else begin D.Step(2969); goto B2969 end;
  B2969:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := 267911168;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2977;
  begin
    case PC of
      2977: goto B2977;
    else D.Trap('invalid continuation') end;
  B2977:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2978, B2999, B3005, B3011, B3017, B3023, B3029, B3055;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2978: goto B2978;
      2999: goto B2999;
      3005: goto B3005;
      3011: goto B3011;
      3017: goto B3017;
      3023: goto B3023;
      3029: goto B3029;
      3055: goto B3055;
    else D.Trap('invalid continuation') end;
  B2978:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    v1 := D.Global(16);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 2999;
    D.Invoke(D.Target(8),8);
    Exit;
  B2999:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3011); goto B3011 end else begin D.Step(3005); goto B3005 end;
  B3005:
    v1 := D.ExternalWord(D.Target(8),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3011:
    v1 := D.Token(0,34);
    D.ResultWord(v1);
    PC := 3017;
    D.Invoke(D.Target(11),6);
    Exit;
  B3017:
    v1 := D.ExternalWord(D.Target(11),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3029); goto B3029 end else begin D.Step(3023); goto B3023 end;
  B3023:
    v1 := D.ExternalWord(D.Target(11),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3029:
    v1 := D.Words[D.Global(16)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Global(5)] := v3;
    v4 := D.Words[D.Global(16)];
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (32768));
    D.Words[D.Global(8)] := v7;
    v8 := D.Check(Int64(v7)+32);
    D.Words[D.Global(10)] := v8;
    v9 := D.Words[D.Global(8)];
    v10 := D.Check(Int64(v9)+16);
    D.Words[D.Global(9)] := v10;
    PC := 3055;
    D.Enter(33,D.Frame^);
    Exit;
  B3055:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    140..140: Routine23;
    151..166: Routine2;
    180..180: Routine3;
    192..192: Routine1;
    207..276: Routine4;
    277..277: Routine5;
    298..383: Routine6;
    394..472: Routine7;
    490..490: Routine28;
    505..551: Routine29;
    552..644: Routine8;
    647..647: Routine30;
    662..708: Routine31;
    709..779: Routine9;
    782..840: Routine32;
    841..970: Routine10;
    971..1024: Routine11;
    1025..1115: Routine12;
    1116..1326: Routine14;
    1327..1475: Routine13;
    1476..2087: Routine15;
    2088..2088: Routine17;
    2098..2098: Routine16;
    2113..2154: Routine18;
    2167..2255: Routine19;
    2259..2361: Routine21;
    2365..2397: Routine20;
    2398..2447: Routine22;
    2450..2544: Routine24;
    2550..2550: Routine25;
    2568..2599: Routine27;
    2600..2747: Routine26;
    2748..2969: Routine33;
    2977..2977: Routine34;
    2978..3055: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
