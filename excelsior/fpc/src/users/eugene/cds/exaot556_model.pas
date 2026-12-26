unit ExAot556_Model;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/Model.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init556(var Image: TCodeModule);
procedure Run556(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init556(var Image: TCodeModule);
  const DataBytes: array[0..231] of Byte = (
    77,111,100,101,108,0,0,0,121,2,0,0,123,2,0,0,125,2,0,0,127,2,0,0,129,2,0,0,136,2,0,0,
    131,2,0,0,133,2,0,0,42,3,0,0,134,3,0,0,116,3,0,0,134,3,0,0,97,3,0,0,134,3,0,0,
    134,3,0,0,59,3,0,0,177,3,0,0,238,3,0,0,238,3,0,0,191,3,0,0,172,3,0,0,211,3,0,0,
    199,3,0,0,215,3,0,0,45,4,0,0,70,4,0,0,83,4,0,0,96,4,0,0,109,4,0,0,170,4,0,0,
    122,4,0,0,135,4,0,0,171,4,0,0,96,0,0,0,103,0,0,0,113,0,0,0,122,0,0,0,140,0,0,0,
    81,1,0,0,193,0,0,0,113,1,0,0,49,2,0,0,179,1,0,0,0,2,0,0,101,2,0,0,105,2,0,0,
    148,2,0,0,235,2,0,0,13,3,0,0,242,3,0,0,28,4,0,0,148,0,0,0,185,0,0,0,18,1,0,0,
    143,2,0,0,139,3,0,0);

  begin with Image do begin
    Name := 'Model'; Path := Name+'.pas';
    Pool := 34; Procs := 24; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 851;
    Imports[1].Target := 850;
    Imports[2].Target := 854;
    Imports[3].Target := 853;
    Imports[4].Target := 55;
  end end;

procedure Run556(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B96;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      96: goto B96;
    else D.Trap('invalid continuation') end;
  B96:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    if (v3<0) or (v3>7) then D.Trap('range');
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B103, B108;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      103: goto B103;
      108: goto B108;
    else D.Trap('invalid continuation') end;
  B103:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    D.Bytes[D.ByteIndex(v2,0)] := Byte(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B113;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      113: goto B113;
    else D.Trap('invalid continuation') end;
  B113:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and not (255);
    v5 := SarLongInt(v4,8 and 31);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B122;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      122: goto B122;
    else D.Trap('invalid continuation') end;
  B122:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Check(Int64(v3)+0)];
    v6 := v5 and (255);
    v7 := D.Take();
    v8 := LongInt(Cardinal(v7) shl (8 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(Int64(v3)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B140;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      140: goto B140;
    else D.Trap('invalid continuation') end;
  B140:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B148, B159, B163, B180;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      148: goto B148;
      159: goto B159;
      163: goto B163;
      180: goto B180;
    else D.Trap('invalid continuation') end;
  B148:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 159;
    D.Invoke(D.Target(3),2);
    Exit;
  B159:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(163); goto B163 end;
  B163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(163); goto B163 end else begin D.Step(180); goto B180 end;
  B180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B185, B192;
  var v1, v2: LongInt;
  begin
    case PC of
      185: goto B185;
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B185:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(17);
    PC := 192;
    D.Invoke(D.Target(3),3);
    Exit;
  B192:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B193, B204, B205, B209, B217, B221, B229, B235, B247, B252, B259, B264;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      193: goto B193;
      204: goto B204;
      205: goto B205;
      209: goto B209;
      217: goto B217;
      221: goto B221;
      229: goto B229;
      235: goto B235;
      247: goto B247;
      252: goto B252;
      259: goto B259;
      264: goto B264;
    else D.Trap('invalid continuation') end;
  B193:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(205); goto B205 end else begin D.Step(204); goto B204 end;
  B204:
    D.ReturnFrame();
    Exit;
  B205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(209); goto B209 end;
  B209:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(229); goto B229 end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 221;
    D.Enter(19,D.Frame^);
    Exit;
  B221:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v4)],16);
    begin D.Step(264); goto B264 end;
  B229:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(252); goto B252 end else begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(252); goto B252 end else begin D.Step(247); goto B247 end;
  B247:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(229); goto B229 end;
  B252:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 16);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(264); goto B264 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(209); goto B209 end;
  B264:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B274, B279, B289, B290, B297, B302, B306, B318, B319, B328, B331;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      274: goto B274;
      279: goto B279;
      289: goto B289;
      290: goto B290;
      297: goto B297;
      302: goto B302;
      306: goto B306;
      318: goto B318;
      319: goto B319;
      328: goto B328;
      331: goto B331;
    else D.Trap('invalid continuation') end;
  B274:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(290); goto B290 end else begin D.Step(289); goto B289 end;
  B289:
    D.ReturnFrame();
    Exit;
  B290:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(302); goto B302 end else begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(290); goto B290 end;
  B302:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(319); goto B319 end else begin D.Step(318); goto B318 end;
  B318:
    D.ReturnFrame();
    Exit;
  B319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(306); goto B306 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 331;
    D.Enter(20,D.Frame^);
    Exit;
  B331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],16);
    begin D.Step(279); goto B279 end;
  end;
  procedure Routine6;
  label B337, B344, B352, B356, B365, B368;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      337: goto B337;
      344: goto B344;
      352: goto B352;
      356: goto B356;
      365: goto B365;
      368: goto B368;
    else D.Trap('invalid continuation') end;
  B337:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 344;
    D.Enter(12,D.Frame^);
    Exit;
  B344:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(365); goto B365 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2147483520);
    PC := 356;
    D.Enter(10,D.Frame^);
    Exit;
  B356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(352); goto B352 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 368;
    D.Enter(21,D.Frame^);
    Exit;
  B368:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B369, B380, B383, B387, B393, B394, B400, B412, B421, B430;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      369: goto B369;
      380: goto B380;
      383: goto B383;
      387: goto B387;
      393: goto B393;
      394: goto B394;
      400: goto B400;
      412: goto B412;
      421: goto B421;
      430: goto B430;
    else D.Trap('invalid continuation') end;
  B369:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(383); goto B383 end else begin D.Step(380); goto B380 end;
  B380:
    D.Trap('TRAP 72');
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(394); goto B394 end else begin D.Step(393); goto B393 end;
  B393:
    D.ReturnFrame();
    Exit;
  B394:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(421); goto B421 end else begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>15) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 2147483520;
    begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(400); goto B400 end else begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(387); goto B387 end;
  end;
  procedure Routine10;
  label B435, B455, B458, B464, B469, B470, B474, B480, B486, B494, B508, B511;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      435: goto B435;
      455: goto B455;
      458: goto B458;
      464: goto B464;
      469: goto B469;
      470: goto B470;
      474: goto B474;
      480: goto B480;
      486: goto B486;
      494: goto B494;
      508: goto B508;
      511: goto B511;
    else D.Trap('invalid continuation') end;
  B435:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and (15);
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 455;
    D.Invoke(D.Target(2),2);
    Exit;
  B455:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(480); goto B480 end else begin D.Step(464); goto B464 end;
  B464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(470); goto B470 end else begin D.Step(469); goto B469 end;
  B469:
    D.ReturnFrame();
    Exit;
  B470:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 474;
    D.Enter(19,D.Frame^);
    Exit;
  B474:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v4)],16);
    begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(494); goto B494 end else begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(458); goto B458 end;
  B494:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(511); goto B511 end else begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 511;
    D.Enter(21,D.Frame^);
    Exit;
  B511:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B512, B530, B533, B538, B540, B545, B553;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      512: goto B512;
      530: goto B530;
      533: goto B533;
      538: goto B538;
      540: goto B540;
      545: goto B545;
      553: goto B553;
    else D.Trap('invalid continuation') end;
  B512:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (15);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(4);
    PC := 530;
    D.Invoke(D.Target(2),2);
    Exit;
  B530:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(540); goto B540 end else begin D.Step(538); goto B538 end;
  B538:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  B540:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(553); goto B553 end else begin D.Step(545); goto B545 end;
  B545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(533); goto B533 end;
  end;
  procedure Routine9;
  label B561, B572, B577, B581, B594, B598, B607, B612;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      561: goto B561;
      572: goto B572;
      577: goto B577;
      581: goto B581;
      594: goto B594;
      598: goto B598;
      607: goto B607;
      612: goto B612;
    else D.Trap('invalid continuation') end;
  B561:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(612); goto B612 end else begin D.Step(577); goto B577 end;
  B577:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(581); goto B581 end;
  B581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(598); goto B598 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 598;
    D.IndirectCall();
    Exit;
  B598:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(581); goto B581 end else begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(572); goto B572 end;
  B612:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B613;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      613: goto B613;
    else D.Trap('invalid continuation') end;
  B613:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B617, B630, B633, B635, B637, B639, B641, B643, B645, B647, B648, B651, B654;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      617: goto B617;
      630: goto B630;
      633: goto B633;
      635: goto B635;
      637: goto B637;
      639: goto B639;
      641: goto B641;
      643: goto B643;
      645: goto B645;
      647: goto B647;
      648: goto B648;
      651: goto B651;
      654: goto B654;
    else D.Trap('invalid continuation') end;
  B617:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=7));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(647); goto B647 end else begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B633:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B635:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B637:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B639:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B641:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B643:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B645:
    D.ResultWord(15);
    D.ReturnFrame();
    Exit;
  B647:
    v1 := D.Argument();
    begin D.Step(648); goto B648 end;
  B648:
    D.Trap('TRAP 69');
    Exit;
  B651:
    D.Trap('TRAP 70');
    Exit;
  B654:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B655;
  var v1, v2: LongInt;
  begin
    case PC of
      655: goto B655;
    else D.Trap('invalid continuation') end;
  B655:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B660, B672, B676, B678, B679, B685, B688, B691, B704, B720, B731, B736, B742;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      660: goto B660;
      672: goto B672;
      676: goto B676;
      678: goto B678;
      679: goto B679;
      685: goto B685;
      688: goto B688;
      691: goto B691;
      704: goto B704;
      720: goto B720;
      731: goto B731;
      736: goto B736;
      742: goto B742;
    else D.Trap('invalid continuation') end;
  B660:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(676); goto B676 end else begin D.Step(672); goto B672 end;
  B672:
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(679); goto B679 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 678;
    D.Enter(13,D.Frame^);
    Exit;
  B678:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 685;
    D.Invoke(D.Target(3),1);
    Exit;
  B685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 688;
    D.Enter(2,D.Frame^);
    Exit;
  B688:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 691;
    D.Enter(4,D.Frame^);
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 1);
    if v4=0 then begin D.Step(720); goto B720 end else begin D.Step(704); goto B704 end;
  B704:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>100) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(704); goto B704 end else begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Token(0,5);
    D.Words[D.Global(2)] := v1;
    v2 := D.Token(0,22);
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 731;
    D.Enter(18,D.Frame^);
    Exit;
  B731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(742); goto B742 end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+4)] := v2;
    begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B747, B753, B757, B767, B770, B771, B772, B777;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      747: goto B747;
      753: goto B753;
      757: goto B757;
      767: goto B767;
      770: goto B770;
      771: goto B771;
      772: goto B772;
      777: goto B777;
    else D.Trap('invalid continuation') end;
  B747:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 753;
    D.Enter(1,D.Frame^);
    Exit;
  B753:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(767); goto B767 end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) * (3));
    v5 := LongInt(Int64(3) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(772); goto B772 end;
  B767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 770;
    D.Enter(1,D.Frame^);
    Exit;
  B770:
    PC := 771;
    D.Enter(13,D.Frame^);
    Exit;
  B771:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 777;
    D.Invoke(D.Target(3),3);
    Exit;
  B777:
    v1 := D.Global(5);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B781, B799, B800, B802, B807, B810, B814, B822, B826, B827, B829, B833, B841, B845, B853, B856, B864, B865, B869, B876, B883, B884, B888, B896, B900, B901, B902, B906;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      781: goto B781;
      799: goto B799;
      800: goto B800;
      802: goto B802;
      807: goto B807;
      810: goto B810;
      814: goto B814;
      822: goto B822;
      826: goto B826;
      827: goto B827;
      829: goto B829;
      833: goto B833;
      841: goto B841;
      845: goto B845;
      853: goto B853;
      856: goto B856;
      864: goto B864;
      865: goto B865;
      869: goto B869;
      876: goto B876;
      883: goto B883;
      884: goto B884;
      888: goto B888;
      896: goto B896;
      900: goto B900;
      901: goto B901;
      902: goto B902;
      906: goto B906;
    else D.Trap('invalid continuation') end;
  B781:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+10;
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(800); goto B800 end else begin D.Step(799); goto B799 end;
  B799:
    D.ReturnFrame();
    Exit;
  B800:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 802;
    D.Enter(1,D.Frame^);
    Exit;
  B802:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(901); goto B901 end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B810:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 814;
    D.Enter(4,D.Frame^);
    Exit;
  B814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(906); goto B906 end else begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 826;
    D.Enter(4,D.Frame^);
    Exit;
  B826:
    D.ReturnFrame();
    Exit;
  B827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(829); goto B829 end;
  B829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 833;
    D.Enter(4,D.Frame^);
    Exit;
  B833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(845); goto B845 end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 845;
    D.Enter(4,D.Frame^);
    Exit;
  B845:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(856); goto B856 end else begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 856;
    D.Enter(16,D.Frame^);
    Exit;
  B856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(829); goto B829 end else begin D.Step(864); goto B864 end;
  B864:
    D.ReturnFrame();
    Exit;
  B865:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 869;
    D.Enter(4,D.Frame^);
    Exit;
  B869:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 876;
    D.Enter(9,D.Frame^);
    Exit;
  B876:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Token(0,16);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 883;
    D.Enter(9,D.Frame^);
    Exit;
  B883:
    D.ReturnFrame();
    Exit;
  B884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 888;
    D.Enter(4,D.Frame^);
    Exit;
  B888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(906); goto B906 end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 900;
    D.Enter(4,D.Frame^);
    Exit;
  B900:
    D.ReturnFrame();
    Exit;
  B901:
    v1 := D.Argument();
    begin D.Step(902); goto B902 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 906;
    D.Enter(4,D.Frame^);
    Exit;
  B906:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B907, B929, B930, B932, B937, B940, B944, B945, B951, B955, B958, B959, B963, B966, B967, B971, B975, B978, B979, B982, B983, B987, B991, B997, B1004, B1005, B1006, B1009;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      907: goto B907;
      929: goto B929;
      930: goto B930;
      932: goto B932;
      937: goto B937;
      940: goto B940;
      944: goto B944;
      945: goto B945;
      951: goto B951;
      955: goto B955;
      958: goto B958;
      959: goto B959;
      963: goto B963;
      966: goto B966;
      967: goto B967;
      971: goto B971;
      975: goto B975;
      978: goto B978;
      979: goto B979;
      982: goto B982;
      983: goto B983;
      987: goto B987;
      991: goto B991;
      997: goto B997;
      1004: goto B1004;
      1005: goto B1005;
      1006: goto B1006;
      1009: goto B1009;
    else D.Trap('invalid continuation') end;
  B907:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+18;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(930); goto B930 end else begin D.Step(929); goto B929 end;
  B929:
    D.ReturnFrame();
    Exit;
  B930:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 932;
    D.Enter(1,D.Frame^);
    Exit;
  B932:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1005); goto B1005 end else begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B940:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 944;
    D.Enter(17,D.Frame^);
    Exit;
  B944:
    D.ReturnFrame();
    Exit;
  B945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    PC := 951;
    D.Enter(15,D.Frame^);
    Exit;
  B951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 955;
    D.Enter(6,D.Frame^);
    Exit;
  B955:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 958;
    D.Enter(15,D.Frame^);
    Exit;
  B958:
    D.ReturnFrame();
    Exit;
  B959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 963;
    D.Enter(6,D.Frame^);
    Exit;
  B963:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 966;
    D.Enter(15,D.Frame^);
    Exit;
  B966:
    D.ReturnFrame();
    Exit;
  B967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 971;
    D.Enter(6,D.Frame^);
    Exit;
  B971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 975;
    D.Enter(6,D.Frame^);
    Exit;
  B975:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 978;
    D.Enter(15,D.Frame^);
    Exit;
  B978:
    D.ReturnFrame();
    Exit;
  B979:
    D.Trap('TRAP 72');
    Exit;
  B982:
    D.ReturnFrame();
    Exit;
  B983:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(987); goto B987 end;
  B987:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 991;
    D.Enter(15,D.Frame^);
    Exit;
  B991:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    PC := 997;
    D.Enter(15,D.Frame^);
    Exit;
  B997:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(987); goto B987 end else begin D.Step(1004); goto B1004 end;
  B1004:
    D.ReturnFrame();
    Exit;
  B1005:
    v1 := D.Argument();
    begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1009;
    D.Enter(15,D.Frame^);
    Exit;
  B1009:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1010, B1014, B1018, B1021, B1029, B1037, B1042, B1047, B1049;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1010: goto B1010;
      1014: goto B1014;
      1018: goto B1018;
      1021: goto B1021;
      1029: goto B1029;
      1037: goto B1037;
      1042: goto B1042;
      1047: goto B1047;
      1049: goto B1049;
    else D.Trap('invalid continuation') end;
  B1010:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 1014;
    D.Enter(1,D.Frame^);
    Exit;
  B1014:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(1021); goto B1021 end else begin D.Step(1018); goto B1018 end;
  B1018:
    D.Trap('TRAP 72');
    Exit;
  B1021:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,23);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1029;
    D.Enter(9,D.Frame^);
    Exit;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Token(0,23);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1037;
    D.Enter(9,D.Frame^);
    Exit;
  B1037:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1042;
    D.Enter(6,D.Frame^);
    Exit;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1047;
    D.Enter(6,D.Frame^);
    Exit;
  B1047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1049;
    D.Enter(15,D.Frame^);
    Exit;
  B1049:
    D.Words[D.Global(5)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1052, B1061, B1066, B1069, B1075, B1081, B1087, B1093, B1094, B1100, B1106, B1107, B1113, B1119, B1120, B1126, B1132, B1133, B1139, B1145, B1146, B1152, B1158, B1159, B1165, B1171, B1177, B1183, B1189, B1190, B1194;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1052: goto B1052;
      1061: goto B1061;
      1066: goto B1066;
      1069: goto B1069;
      1075: goto B1075;
      1081: goto B1081;
      1087: goto B1087;
      1093: goto B1093;
      1094: goto B1094;
      1100: goto B1100;
      1106: goto B1106;
      1107: goto B1107;
      1113: goto B1113;
      1119: goto B1119;
      1120: goto B1120;
      1126: goto B1126;
      1132: goto B1132;
      1133: goto B1133;
      1139: goto B1139;
      1145: goto B1145;
      1146: goto B1146;
      1152: goto B1152;
      1158: goto B1158;
      1159: goto B1159;
      1165: goto B1165;
      1171: goto B1171;
      1177: goto B1177;
      1183: goto B1183;
      1189: goto B1189;
      1190: goto B1190;
      1194: goto B1194;
    else D.Trap('invalid continuation') end;
  B1052:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+26;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1061;
    D.Enter(1,D.Frame^);
    Exit;
  B1061:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1190); goto B1190 end else begin D.Step(1066); goto B1066 end;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1069:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1075;
    D.IndirectCall();
    Exit;
  B1075:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1081;
    D.IndirectCall();
    Exit;
  B1081:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 1087;
    D.IndirectCall();
    Exit;
  B1087:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 1093;
    D.IndirectCall();
    Exit;
  B1093:
    D.ReturnFrame();
    Exit;
  B1094:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    PC := 1100;
    D.IndirectCall();
    Exit;
  B1100:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1106;
    D.IndirectCall();
    Exit;
  B1106:
    D.ReturnFrame();
    Exit;
  B1107:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1113;
    D.IndirectCall();
    Exit;
  B1113:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1119;
    D.IndirectCall();
    Exit;
  B1119:
    D.ReturnFrame();
    Exit;
  B1120:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1126;
    D.IndirectCall();
    Exit;
  B1126:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    PC := 1132;
    D.IndirectCall();
    Exit;
  B1132:
    D.ReturnFrame();
    Exit;
  B1133:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1139;
    D.IndirectCall();
    Exit;
  B1139:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1145;
    D.IndirectCall();
    Exit;
  B1145:
    D.ReturnFrame();
    Exit;
  B1146:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1152;
    D.IndirectCall();
    Exit;
  B1152:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1158;
    D.IndirectCall();
    Exit;
  B1158:
    D.ReturnFrame();
    Exit;
  B1159:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1165;
    D.IndirectCall();
    Exit;
  B1165:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    PC := 1171;
    D.IndirectCall();
    Exit;
  B1171:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 1177;
    D.IndirectCall();
    Exit;
  B1177:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 1183;
    D.IndirectCall();
    Exit;
  B1183:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 1189;
    D.IndirectCall();
    Exit;
  B1189:
    D.ReturnFrame();
    Exit;
  B1190:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1194:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1195;
  begin
    case PC of
      1195: goto B1195;
    else D.Trap('invalid continuation') end;
  B1195:
    D.Words[D.Global(5)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    96..96: Routine1;
    103..108: Routine2;
    113..113: Routine3;
    122..122: Routine4;
    140..140: Routine5;
    148..180: Routine19;
    185..192: Routine20;
    193..264: Routine7;
    274..331: Routine21;
    337..368: Routine6;
    369..430: Routine8;
    435..511: Routine10;
    512..553: Routine11;
    561..612: Routine9;
    613..613: Routine12;
    617..654: Routine13;
    655..655: Routine22;
    660..742: Routine14;
    747..777: Routine15;
    781..906: Routine16;
    907..1009: Routine23;
    1010..1049: Routine17;
    1052..1194: Routine18;
    1195..1195: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
