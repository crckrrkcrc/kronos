unit ExAot550_DWS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/DWS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init550(var Image: TCodeModule);
procedure Run550(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init550(var Image: TCodeModule);
  const DataBytes: array[0..175] of Byte = (
    68,87,83,0,137,7,0,0,193,7,0,0,193,7,0,0,193,7,0,0,182,7,0,0,191,8,0,0,120,0,0,0,
    130,0,0,0,143,0,0,0,160,0,0,0,177,0,0,0,194,0,0,0,206,0,0,0,220,0,0,0,123,8,0,0,
    177,1,0,0,118,7,0,0,194,7,0,0,37,8,0,0,238,0,0,0,13,2,0,0,109,2,0,0,122,2,0,0,
    135,2,0,0,104,5,0,0,127,5,0,0,194,5,0,0,221,5,0,0,246,5,0,0,76,6,0,0,152,6,0,0,
    176,6,0,0,236,6,0,0,33,7,0,0,79,7,0,0,23,0,0,0,30,0,0,0,20,0,0,0,44,1,0,0,
    19,0,0,0,44,1,0,0,2,0,0,0,6,0,0,0);

  begin with Image do begin
    Name := 'DWS'; Path := Name+'.pas';
    Pool := 6; Procs := 30; Code := Procs;
    Multi := 4; Extra := 636;
    Globals := 34; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 569;
    Imports[1].Target := 568;
    Imports[2].Target := 854;
    Imports[3].Target := 853;
    Imports[4].Target := 559;
    Imports[5].Target := 567;
    Imports[6].Target := 55;
    Imports[7].Target := 556;
  end end;

procedure Run550(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B120;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B120:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(Int64(v2)+(v5))];
    v7 := D.Bytes[D.ByteIndex(v6,v1)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B130;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      130: goto B130;
    else D.Trap('invalid continuation') end;
  B130:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v5);
    v6 := D.Words[D.Check(Int64(v3)+(v4))];
    v7 := D.Words[D.Check(Int64(v2)+(v6))];
    v8 := D.Take();
    D.Bytes[D.ByteIndex(v7,v1)] := Byte(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B143;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      143: goto B143;
    else D.Trap('invalid continuation') end;
  B143:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v5,1 and 31);
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := SarLongInt(v4,1 and 31);
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B160;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      160: goto B160;
    else D.Trap('invalid continuation') end;
  B160:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := SarLongInt(v2,1 and 31);
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := SarLongInt(v1,1 and 31);
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Take();
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B177;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      177: goto B177;
    else D.Trap('invalid continuation') end;
  B177:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := SarLongInt(v5,1 and 31);
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := SarLongInt(v4,1 and 31);
    v10 := LongInt(Int64(v8) + (v9));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B194;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      194: goto B194;
    else D.Trap('invalid continuation') end;
  B194:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := D.Words[D.Check(Int64(v2)+(v6))];
    v8 := D.Bytes[D.ByteIndex(v7,v1)];
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B206;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      206: goto B206;
    else D.Trap('invalid continuation') end;
  B206:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+(4))];
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := D.Bytes[D.ByteIndex(v8,v4)];
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B220;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      220: goto B220;
    else D.Trap('invalid continuation') end;
  B220:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := 5+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+4)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+(5))];
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    v12 := D.Bytes[D.ByteIndex(v11,v7)];
    D.ResultWord(v12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B238, B246, B247, B251, B255, B258, B284, B291, B302, B311, B328, B341, B350, B359, B377, B388, B395, B406, B421, B430;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      238: goto B238;
      246: goto B246;
      247: goto B247;
      251: goto B251;
      255: goto B255;
      258: goto B258;
      284: goto B284;
      291: goto B291;
      302: goto B302;
      311: goto B311;
      328: goto B328;
      341: goto B341;
      350: goto B350;
      359: goto B359;
      377: goto B377;
      388: goto B388;
      395: goto B395;
      406: goto B406;
      421: goto B421;
      430: goto B430;
    else D.Trap('invalid continuation') end;
  B238:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v2 := D.Words[D.Global(6)];
    if v2=0 then begin D.Step(247); goto B247 end else begin D.Step(246); goto B246 end;
  B246:
    PC := 247;
    D.Enter(10,D.Frame^);
    Exit;
  B247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 251;
    D.Invoke(D.Target(1),1);
    Exit;
  B251:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(258); goto B258 end else begin D.Step(255); goto B255 end;
  B255:
    D.Trap('TRAP 72');
    Exit;
  B258:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := KronosDivide(v2,24,kdDiv);
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(4)] := v4;
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.Words[D.Global(7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := KronosDivide(v8,24,kdDiv);
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Global(5)] := v10;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 5;
    begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 291;
    D.Invoke(D.Target(6),1);
    Exit;
  B291:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(350); goto B350 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 311;
    D.Invoke(D.Target(6),1);
    Exit;
  B311:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(341); goto B341 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(328); goto B328 end else begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(302); goto B302 end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(284); goto B284 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Global(8)] := v6;
    v7 := D.Global(3);
    v8 := D.Words[D.Global(8)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 377;
    D.Invoke(D.Target(6),1);
    Exit;
  B377:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(430); goto B430 end else begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 395;
    D.Invoke(D.Target(6),1);
    Exit;
  B395:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(421); goto B421 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+(v4))] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(406); goto B406 end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(388); goto B388 end else begin D.Step(430); goto B430 end;
  B430:
    D.Words[D.Global(6)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B433, B439, B440, B453, B460, B469, B475, B479, B490, B499, B508, B515, B524;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      433: goto B433;
      439: goto B439;
      440: goto B440;
      453: goto B453;
      460: goto B460;
      469: goto B469;
      475: goto B475;
      479: goto B479;
      490: goto B490;
      499: goto B499;
      508: goto B508;
      515: goto B515;
      524: goto B524;
    else D.Trap('invalid continuation') end;
  B433:
    D.Reserve(4);
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(440); goto B440 end else begin D.Step(439); goto B439 end;
  B439:
    D.ReturnFrame();
    Exit;
  B440:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(469); goto B469 end else begin D.Step(453); goto B453 end;
  B453:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(9)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 460;
    D.Invoke(D.Target(6),3);
    Exit;
  B460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(453); goto B453 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Global(3);
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 475;
    D.Invoke(D.Target(6),3);
    Exit;
  B475:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 5;
    begin D.Step(479); goto B479 end;
  B479:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(508); goto B508 end else begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 499;
    D.Invoke(D.Target(6),3);
    Exit;
  B499:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(490); goto B490 end else begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 515;
    D.Invoke(D.Target(6),3);
    Exit;
  B515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(479); goto B479 end else begin D.Step(524); goto B524 end;
  B524:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B525, B533, B544, B563, B572, B581, B592, B611, B620;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      525: goto B525;
      533: goto B533;
      544: goto B544;
      563: goto B563;
      572: goto B572;
      581: goto B581;
      592: goto B592;
      611: goto B611;
      620: goto B620;
    else D.Trap('invalid continuation') end;
  B525:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(533); goto B533 end;
  B533:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(572); goto B572 end else begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Global(7)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 563;
    D.Invoke(D.Target(5),1);
    Exit;
  B563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(544); goto B544 end else begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(533); goto B533 end else begin D.Step(581); goto B581 end;
  B581:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(620); goto B620 end else begin D.Step(592); goto B592 end;
  B592:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(Int64(v3)+0)] := 2147483520;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    v11 := D.Words[D.Global(9)];
    v12 := LongInt(Int64(v11) - (1));
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 611;
    D.Invoke(D.Target(5),1);
    Exit;
  B611:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(592); goto B592 end else begin D.Step(620); goto B620 end;
  B620:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B621, B630, B632;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      621: goto B621;
      630: goto B630;
      632: goto B632;
    else D.Trap('invalid continuation') end;
  B621:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(632); goto B632 end else begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B632:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B634, B643, B645;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      634: goto B634;
      643: goto B643;
      645: goto B645;
    else D.Trap('invalid continuation') end;
  B634:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(645); goto B645 end else begin D.Step(643); goto B643 end;
  B643:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B647, B694, B702, B710, B718, B727, B732, B734, B742, B747, B750, B757, B798, B800, B805, B807, B812, B816, B821, B825, B836, B845, B854, B864, B871, B877, B884, B890, B900, B902, B912, B932, B938, B945, B951, B958, B964, B974, B984, B985, B1026, B1028, B1033, B1035, B1040, B1044, B1049, B1053, B1063, B1072, B1081, B1091, B1098, B1104, B1111, B1117, B1127, B1129, B1139, B1159, B1165, B1172, B1178, B1185, B1191, B1201, B1211, B1212, B1218, B1232, B1244, B1258, B1274, B1284, B1304, B1310, B1316, B1324, B1329, B1334, B1339, B1344, B1351, B1363, B1373, B1383;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      647: goto B647;
      694: goto B694;
      702: goto B702;
      710: goto B710;
      718: goto B718;
      727: goto B727;
      732: goto B732;
      734: goto B734;
      742: goto B742;
      747: goto B747;
      750: goto B750;
      757: goto B757;
      798: goto B798;
      800: goto B800;
      805: goto B805;
      807: goto B807;
      812: goto B812;
      816: goto B816;
      821: goto B821;
      825: goto B825;
      836: goto B836;
      845: goto B845;
      854: goto B854;
      864: goto B864;
      871: goto B871;
      877: goto B877;
      884: goto B884;
      890: goto B890;
      900: goto B900;
      902: goto B902;
      912: goto B912;
      932: goto B932;
      938: goto B938;
      945: goto B945;
      951: goto B951;
      958: goto B958;
      964: goto B964;
      974: goto B974;
      984: goto B984;
      985: goto B985;
      1026: goto B1026;
      1028: goto B1028;
      1033: goto B1033;
      1035: goto B1035;
      1040: goto B1040;
      1044: goto B1044;
      1049: goto B1049;
      1053: goto B1053;
      1063: goto B1063;
      1072: goto B1072;
      1081: goto B1081;
      1091: goto B1091;
      1098: goto B1098;
      1104: goto B1104;
      1111: goto B1111;
      1117: goto B1117;
      1127: goto B1127;
      1129: goto B1129;
      1139: goto B1139;
      1159: goto B1159;
      1165: goto B1165;
      1172: goto B1172;
      1178: goto B1178;
      1185: goto B1185;
      1191: goto B1191;
      1201: goto B1201;
      1211: goto B1211;
      1212: goto B1212;
      1218: goto B1218;
      1232: goto B1232;
      1244: goto B1244;
      1258: goto B1258;
      1274: goto B1274;
      1284: goto B1284;
      1304: goto B1304;
      1310: goto B1310;
      1316: goto B1316;
      1324: goto B1324;
      1329: goto B1329;
      1334: goto B1334;
      1339: goto B1339;
      1344: goto B1344;
      1351: goto B1351;
      1363: goto B1363;
      1373: goto B1373;
      1383: goto B1383;
    else D.Trap('invalid continuation') end;
  B647:
    D.SaveValues();
    D.Reserve(19);
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.ExternalWord(D.Target(4),3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+18)] := v6;
    v7 := D.ExternalWord(D.Target(4),4);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+19)] := v9;
    v10 := D.ExternalWord(D.Target(4),5);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+20)] := v12;
    v13 := D.ExternalWord(D.Target(4),6);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := LongInt(Int64(v13) + (v14));
    D.Words[D.Check(D.Frame^+12)] := v15;
    v16 := LongInt(Int64(v15) * (v15));
    D.Words[D.Check(D.Frame^+13)] := v16;
    v17 := D.Words[D.Check(D.Frame^+17)];
    v18 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 694;
    D.Enter(16,D.Frame^);
    Exit;
  B694:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 702;
    D.Enter(17,D.Frame^);
    Exit;
  B702:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 710;
    D.Enter(16,D.Frame^);
    Exit;
  B710:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+23)] := v1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 718;
    D.Enter(17,D.Frame^);
    Exit;
  B718:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+24)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(732); goto B732 end end else begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(732); goto B732 end;
  B732:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(747); goto B747 end end else begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1212); goto B1212 end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(747); goto B747 end;
  B747:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1212); goto B1212 end else begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(985); goto B985 end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := KronosDivide(v8,24,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+23)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12)+23);
    v14 := KronosDivide(v13,24,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+24)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := KronosDivide(v17,24,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := Ord(v19 < 0);
    if v20=0 then begin D.Step(800); goto B800 end else begin D.Step(798); goto B798 end;
  B798:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(807); goto B807 end else begin D.Step(805); goto B805 end;
  B805:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(816); goto B816 end else begin D.Step(812); goto B812 end;
  B812:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(825); goto B825 end else begin D.Step(821); goto B821 end;
  B821:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+25)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1211); goto B1211 end else begin D.Step(836); goto B836 end;
  B836:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(902); goto B902 end else begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(902); goto B902 end else begin D.Step(854); goto B854 end;
  B854:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(974); goto B974 end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(877); goto B877 end else begin D.Step(871); goto B871 end;
  B871:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 877;
    D.IndirectCall();
    Exit;
  B877:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(890); goto B890 end else begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 890;
    D.IndirectCall();
    Exit;
  B890:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(864); goto B864 end else begin D.Step(900); goto B900 end;
  B900:
    begin D.Step(974); goto B974 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(974); goto B974 end else begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) * (24));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 932;
    D.Invoke(D.Target(8),13);
    Exit;
  B932:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := Ord(v2 <= v1);
    if v3=0 then begin D.Step(964); goto B964 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(951); goto B951 end else begin D.Step(945); goto B945 end;
  B945:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 951;
    D.IndirectCall();
    Exit;
  B951:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(964); goto B964 end else begin D.Step(958); goto B958 end;
  B958:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 964;
    D.IndirectCall();
    Exit;
  B964:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(912); goto B912 end else begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(836); goto B836 end else begin D.Step(984); goto B984 end;
  B984:
    D.ReturnFrame();
    Exit;
  B985:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+22)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := KronosDivide(v8,24,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12)+23);
    v14 := KronosDivide(v13,24,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Words[D.Check(D.Frame^+19)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := KronosDivide(v17,24,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := Ord(v19 < 0);
    if v20=0 then begin D.Step(1028); goto B1028 end else begin D.Step(1026); goto B1026 end;
  B1026:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1028); goto B1028 end;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1033); goto B1033 end;
  B1033:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1044); goto B1044 end else begin D.Step(1040); goto B1040 end;
  B1040:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1053); goto B1053 end else begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+25)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1129); goto B1129 end else begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) * (24));
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1129); goto B1129 end else begin D.Step(1081); goto B1081 end;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1091); goto B1091 end;
  B1091:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(1104); goto B1104 end else begin D.Step(1098); goto B1098 end;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1104;
    D.IndirectCall();
    Exit;
  B1104:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(1117); goto B1117 end else begin D.Step(1111); goto B1111 end;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1117;
    D.IndirectCall();
    Exit;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1127); goto B1127 end;
  B1127:
    begin D.Step(1201); goto B1201 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1139); goto B1139 end;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) * (24));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1159;
    D.Invoke(D.Target(8),13);
    Exit;
  B1159:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := Ord(v2 <= v1);
    if v3=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 1 and (v1);
    if v2=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1172); goto B1172 end;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1178;
    D.IndirectCall();
    Exit;
  B1178:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := 2 and (v1);
    if v2=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1191;
    D.IndirectCall();
    Exit;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1139); goto B1139 end else begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1063); goto B1063 end else begin D.Step(1211); goto B1211 end;
  B1211:
    D.ReturnFrame();
    Exit;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1218;
    D.Enter(16,D.Frame^);
    Exit;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1232;
    D.Enter(17,D.Frame^);
    Exit;
  B1232:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1244;
    D.Enter(16,D.Frame^);
    Exit;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := LongInt(Int64(v3)+23);
    v5 := KronosDivide(v4,24,kdDiv);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+19)];
    v7 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1258;
    D.Enter(17,D.Frame^);
    Exit;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+25)] := v6;
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(1383); goto B1383 end else begin D.Step(1274); goto B1274 end;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+26)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1373); goto B1373 end else begin D.Step(1284); goto B1284 end;
  B1284:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) * (24));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) * (24));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 1304;
    D.Invoke(D.Target(8),13);
    Exit;
  B1304:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := Ord(v2 <= v1);
    if v3=0 then begin D.Step(1363); goto B1363 end else begin D.Step(1310); goto B1310 end;
  B1310:
    D.Words[D.Check(D.Frame^+16)] := 0;
    D.Words[D.Check(D.Frame^+27)] := 1;
    begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.ExternalWord(D.Target(4),8);
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1324); goto B1324 end;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1329); goto B1329 end;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1351); goto B1351 end else begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1351;
    D.IndirectCall();
    Exit;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+27)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1363); goto B1363 end;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1373); goto B1373 end;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+25)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1383); goto B1383 end;
  B1383:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1384, B1389, B1395, B1401, B1404, B1406;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1384: goto B1384;
      1389: goto B1389;
      1395: goto B1395;
      1401: goto B1401;
      1404: goto B1404;
      1406: goto B1406;
    else D.Trap('invalid continuation') end;
  B1384:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1389;
    D.Invoke(D.Target(4),2);
    Exit;
  B1389:
    v1 := D.ExternalWord(D.Target(4),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1395); goto B1395 end;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1401;
    D.Enter(18,D.Frame^);
    Exit;
  B1401:
    PC := 1404;
    D.Invoke(D.Target(4),3);
    Exit;
  B1404:
    begin D.Step(1389); goto B1389 end;
  B1406:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1407, B1415, B1421, B1428, B1447, B1452, B1457, B1462, B1468, B1471, B1473;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1407: goto B1407;
      1415: goto B1415;
      1421: goto B1421;
      1428: goto B1428;
      1447: goto B1447;
      1452: goto B1452;
      1457: goto B1457;
      1462: goto B1462;
      1468: goto B1468;
      1471: goto B1471;
      1473: goto B1473;
    else D.Trap('invalid continuation') end;
  B1407:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1415;
    D.Invoke(D.Target(4),2);
    Exit;
  B1415:
    v1 := D.ExternalWord(D.Target(4),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1473); goto B1473 end else begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.ExternalWord(D.Target(4),7);
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := KronosDivide(v1,24,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.ExternalWord(D.Target(4),4);
    v4 := KronosDivide(v3,24,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1447); goto B1447 end;
  B1447:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1462); goto B1462 end;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1468;
    D.IndirectCall();
    Exit;
  B1468:
    PC := 1471;
    D.Invoke(D.Target(4),3);
    Exit;
  B1471:
    begin D.Step(1415); goto B1415 end;
  B1473:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1474, B1487;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1474: goto B1474;
      1487: goto B1487;
    else D.Trap('invalid continuation') end;
  B1474:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(2)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1487;
    D.Enter(8,D.Frame^);
    Exit;
  B1487:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 or (v4);
    D.Store(v6);
    v7 := D.Argument();
    v8 := D.Words[D.Check(Int64(v7)+(5))];
    v9 := D.Argument();
    v10 := D.Words[D.Check(Int64(v9)+(v8))];
    v11 := D.Argument();
    v12 := D.Take();
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(v12);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1501, B1514;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1501: goto B1501;
      1514: goto B1514;
    else D.Trap('invalid continuation') end;
  B1501:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(2)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1514;
    D.Enter(8,D.Frame^);
    Exit;
  B1514:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 or (16);
    D.Store(v3);
    v4 := D.Argument();
    v5 := D.Words[D.Check(Int64(v4)+(5))];
    v6 := D.Argument();
    v7 := D.Words[D.Check(Int64(v6)+(v5))];
    v8 := D.Argument();
    v9 := D.Take();
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1526, B1539, B1543, B1551, B1569, B1590, B1598, B1611;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1526: goto B1526;
      1539: goto B1539;
      1543: goto B1543;
      1551: goto B1551;
      1569: goto B1569;
      1590: goto B1590;
      1598: goto B1598;
      1611: goto B1611;
    else D.Trap('invalid continuation') end;
  B1526:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(4) + (v4));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(2)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1539;
    D.Enter(8,D.Frame^);
    Exit;
  B1539:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1611); goto B1611 end else begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1551;
    D.Enter(8,D.Frame^);
    Exit;
  B1551:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 and not (v4);
    D.Store(v6);
    v7 := D.Argument();
    v8 := D.Words[D.Check(Int64(v7)+(5))];
    v9 := D.Argument();
    v10 := D.Words[D.Check(Int64(v9)+(v8))];
    v11 := D.Argument();
    v12 := D.Take();
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Global(2)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1569;
    D.Enter(6,D.Frame^);
    Exit;
  B1569:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v7);
    v8 := LongInt(Int64(v6) + (2));
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    v10 := D.Words[D.Check(Int64(v4)+(v9))];
    v11 := D.Take();
    D.Bytes[D.ByteIndex(v10,v3)] := Byte(v11);
    v12 := D.ExternalWord(D.Target(4),9);
    if v12=0 then begin D.Step(1611); goto B1611 end else begin D.Step(1590); goto B1590 end;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1598;
    D.Enter(8,D.Frame^);
    Exit;
  B1598:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(2) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 or (v4);
    D.Store(v6);
    v7 := D.Argument();
    v8 := D.Words[D.Check(Int64(v7)+(5))];
    v9 := D.Argument();
    v10 := D.Words[D.Check(Int64(v9)+(v8))];
    v11 := D.Argument();
    v12 := D.Take();
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(v12);
    begin D.Step(1611); goto B1611 end;
  B1611:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1612, B1623, B1627, B1635, B1654, B1669, B1677, B1687;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1612: goto B1612;
      1623: goto B1623;
      1627: goto B1627;
      1635: goto B1635;
      1654: goto B1654;
      1669: goto B1669;
      1677: goto B1677;
      1687: goto B1687;
    else D.Trap('invalid continuation') end;
  B1612:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(4);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1623;
    D.Enter(8,D.Frame^);
    Exit;
  B1623:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1627); goto B1627 end;
  B1627:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1635;
    D.Enter(8,D.Frame^);
    Exit;
  B1635:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 and not (16);
    D.Store(v3);
    v4 := D.Argument();
    v5 := D.Words[D.Check(Int64(v4)+(5))];
    v6 := D.Argument();
    v7 := D.Words[D.Check(Int64(v6)+(v5))];
    v8 := D.Argument();
    v9 := D.Take();
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(2)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Global(2)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 1654;
    D.Enter(7,D.Frame^);
    Exit;
  B1654:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.Store(v3);
    v4 := D.Argument();
    v5 := D.Words[D.Check(Int64(v4)+(4))];
    v6 := D.Argument();
    v7 := D.Words[D.Check(Int64(v6)+(v5))];
    v8 := D.Argument();
    v9 := D.Take();
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    v10 := D.ExternalWord(D.Target(4),9);
    if v10=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1677;
    D.Enter(8,D.Frame^);
    Exit;
  B1677:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 or (2);
    D.Store(v3);
    v4 := D.Argument();
    v5 := D.Words[D.Check(Int64(v4)+(5))];
    v6 := D.Argument();
    v7 := D.Words[D.Check(Int64(v6)+(v5))];
    v8 := D.Argument();
    v9 := D.Take();
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    begin D.Step(1687); goto B1687 end;
  B1687:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1688, B1701;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1688: goto B1688;
      1701: goto B1701;
    else D.Trap('invalid continuation') end;
  B1688:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(2)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1701;
    D.Enter(8,D.Frame^);
    Exit;
  B1701:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 or (1);
    D.Store(v3);
    v4 := D.Argument();
    v5 := D.Words[D.Check(Int64(v4)+(5))];
    v6 := D.Argument();
    v7 := D.Words[D.Check(Int64(v6)+(v5))];
    v8 := D.Argument();
    v9 := D.Take();
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1712, B1725, B1729, B1737, B1755, B1771;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1712: goto B1712;
      1725: goto B1725;
      1729: goto B1729;
      1737: goto B1737;
      1755: goto B1755;
      1771: goto B1771;
    else D.Trap('invalid continuation') end;
  B1712:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(4) + (v4));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(2)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1725;
    D.Enter(8,D.Frame^);
    Exit;
  B1725:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1771); goto B1771 end else begin D.Step(1729); goto B1729 end;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1737;
    D.Enter(8,D.Frame^);
    Exit;
  B1737:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 and not (v4);
    D.Store(v6);
    v7 := D.Argument();
    v8 := D.Words[D.Check(Int64(v7)+(5))];
    v9 := D.Argument();
    v10 := D.Words[D.Check(Int64(v9)+(v8))];
    v11 := D.Argument();
    v12 := D.Take();
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Global(2)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1755;
    D.Enter(6,D.Frame^);
    Exit;
  B1755:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v7);
    v8 := LongInt(Int64(v6) + (2));
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    v10 := D.Words[D.Check(Int64(v4)+(v9))];
    v11 := D.Take();
    D.Bytes[D.ByteIndex(v10,v3)] := Byte(v11);
    begin D.Step(1771); goto B1771 end;
  B1771:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1772, B1783, B1787, B1795, B1814, B1824;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1772: goto B1772;
      1783: goto B1783;
      1787: goto B1787;
      1795: goto B1795;
      1814: goto B1814;
      1824: goto B1824;
    else D.Trap('invalid continuation') end;
  B1772:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ResultWord(4);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1783;
    D.Enter(8,D.Frame^);
    Exit;
  B1783:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1824); goto B1824 end else begin D.Step(1787); goto B1787 end;
  B1787:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1795;
    D.Enter(8,D.Frame^);
    Exit;
  B1795:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 and not (16);
    D.Store(v3);
    v4 := D.Argument();
    v5 := D.Words[D.Check(Int64(v4)+(5))];
    v6 := D.Argument();
    v7 := D.Words[D.Check(Int64(v6)+(v5))];
    v8 := D.Argument();
    v9 := D.Take();
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(2)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.SaveValues();
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Global(2)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 1814;
    D.Enter(7,D.Frame^);
    Exit;
  B1814:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    D.Store(v3);
    v4 := D.Argument();
    v5 := D.Words[D.Check(Int64(v4)+(4))];
    v6 := D.Argument();
    v7 := D.Words[D.Check(Int64(v6)+(v5))];
    v8 := D.Argument();
    v9 := D.Take();
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    begin D.Step(1824); goto B1824 end;
  B1824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1825, B1838, B1842, B1850, B1870;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1825: goto B1825;
      1838: goto B1838;
      1842: goto B1842;
      1850: goto B1850;
      1870: goto B1870;
    else D.Trap('invalid continuation') end;
  B1825:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(4) + (v4));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(2)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1838;
    D.Enter(8,D.Frame^);
    Exit;
  B1838:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(1870); goto B1870 end else begin D.Step(1842); goto B1842 end;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1850;
    D.Enter(8,D.Frame^);
    Exit;
  B1850:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(4) + (v2));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := D.Argument();
    v6 := v5 and not (v4);
    D.Store(v6);
    v7 := D.Argument();
    v8 := D.Words[D.Check(Int64(v7)+(5))];
    v9 := D.Argument();
    v10 := D.Words[D.Check(Int64(v9)+(v8))];
    v11 := D.Argument();
    v12 := D.Take();
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(v12);
    v13 := D.Words[D.Global(18)];
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1870;
    D.IndirectCall();
    Exit;
  B1870:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1871, B1882, B1890, B1894, B1909;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1871: goto B1871;
      1882: goto B1882;
      1890: goto B1890;
      1894: goto B1894;
      1909: goto B1909;
    else D.Trap('invalid continuation') end;
  B1871:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(4),9);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1909); goto B1909 end else begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 > 299);
    if v2=0 then begin D.Step(1894); goto B1894 end else begin D.Step(1890); goto B1890 end;
  B1890:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1894:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Global(20)];
    v5 := D.Words[D.Global(21)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    v7 := D.Global(21);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1909); goto B1909 end;
  B1909:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1910, B1921, B1926, B1929, B1938, B1947, B1957, B1967, B1973, B1974, B1983, B1984, B1985;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1910: goto B1910;
      1921: goto B1921;
      1926: goto B1926;
      1929: goto B1929;
      1938: goto B1938;
      1947: goto B1947;
      1957: goto B1957;
      1967: goto B1967;
      1973: goto B1973;
      1974: goto B1974;
      1983: goto B1983;
      1984: goto B1984;
      1985: goto B1985;
    else D.Trap('invalid continuation') end;
  B1910:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1921;
    D.Invoke(D.Target(1),1);
    Exit;
  B1921:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1984); goto B1984 end else begin D.Step(1926); goto B1926 end;
  B1926:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,21);
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1938;
    D.Enter(19,D.Frame^);
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,23);
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1947;
    D.Enter(19,D.Frame^);
    Exit;
  B1947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,22);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1957;
    D.Enter(19,D.Frame^);
    Exit;
  B1957:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,24);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1967;
    D.Enter(19,D.Frame^);
    Exit;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Token(0,25);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1973;
    D.Enter(20,D.Frame^);
    Exit;
  B1973:
    D.ReturnFrame();
    Exit;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,11);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1983;
    D.Invoke(D.Target(1),9);
    Exit;
  B1983:
    D.ReturnFrame();
    Exit;
  B1984:
    v1 := D.Argument();
    begin D.Step(1985); goto B1985 end;
  B1985:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1986, B2031, B2040, B2050, B2060, B2066, B2075, B2084;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1986: goto B1986;
      2031: goto B2031;
      2040: goto B2040;
      2050: goto B2050;
      2060: goto B2060;
      2066: goto B2066;
      2075: goto B2075;
      2084: goto B2084;
    else D.Trap('invalid continuation') end;
  B1986:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(23)];
    v4 := D.Words[D.Global(24)];
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v9)+2)] := v10;
    v11 := D.Words[D.Global(21)];
    D.Words[D.Global(22)] := v11;
    v12 := D.Global(24);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(17)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(18)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Token(0,21);
    v17 := D.Words[D.Global(11)];
    v18 := D.Words[D.Global(13)];
    v19 := D.Words[D.Global(15)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 2031;
    D.Enter(19,D.Frame^);
    Exit;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,26);
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2040;
    D.Enter(19,D.Frame^);
    Exit;
  B2040:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,22);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2050;
    D.Enter(19,D.Frame^);
    Exit;
  B2050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,27);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2060;
    D.Enter(19,D.Frame^);
    Exit;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,29);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2066;
    D.Enter(20,D.Frame^);
    Exit;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,21);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2075;
    D.Enter(19,D.Frame^);
    Exit;
  B2075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,28);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2084;
    D.Enter(19,D.Frame^);
    Exit;
  B2084:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2085, B2100, B2120, B2139, B2142, B2169, B2170;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2085: goto B2085;
      2100: goto B2100;
      2120: goto B2120;
      2139: goto B2139;
      2142: goto B2142;
      2169: goto B2169;
      2170: goto B2170;
    else D.Trap('invalid continuation') end;
  B2085:
    D.Reserve(2);
    v1 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(21)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2139); goto B2139 end else begin D.Step(2100); goto B2100 end;
  B2100:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(20)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Words[D.Global(2)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Global(19)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    v11 := D.Words[D.Global(20)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    v14 := D.Words[D.Global(2)];
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 2120;
    D.Enter(8,D.Frame^);
    Exit;
  B2120:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := v2 and not (1);
    D.Store(v3);
    v4 := D.Argument();
    v5 := D.Words[D.Check(Int64(v4)+(5))];
    v6 := D.Argument();
    v7 := D.Words[D.Check(Int64(v6)+(v5))];
    v8 := D.Argument();
    v9 := D.Take();
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(2100); goto B2100 end else begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    PC := 2142;
    D.Enter(11,D.Frame^);
    Exit;
  B2142:
    v1 := D.Global(24);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(21)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Global(22)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Global(17)] := v9;
    v10 := D.Words[D.Global(24)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(2170); goto B2170 end else begin D.Step(2169); goto B2169 end;
  B2169:
    PC := 2170;
    D.Enter(15,D.Frame^);
    Exit;
  B2170:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B2171, B2236, B2238;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      2171: goto B2171;
      2236: goto B2236;
      2238: goto B2238;
    else D.Trap('invalid continuation') end;
  B2171:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.ExternalWord(D.Target(7),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (8));
    D.Words[D.Global(11)] := v8;
    v9 := D.ExternalWord(D.Target(7),2);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Cardinal(v10) shl (3 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (8));
    D.Words[D.Global(12)] := v14;
    v15 := D.ExternalWord(D.Target(7),2);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Cardinal(v16) shl (3 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(Int64(v18)+3)];
    D.Words[D.Global(13)] := v19;
    v20 := D.ExternalWord(D.Target(7),2);
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(Cardinal(v21) shl (3 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(Int64(v23)+4)];
    D.Words[D.Global(15)] := v24;
    v25 := D.ExternalWord(D.Target(7),2);
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := LongInt(Cardinal(v26) shl (3 and 31));
    v28 := LongInt(Int64(v25) + (v27));
    v29 := D.Words[D.Check(Int64(v28)+5)];
    D.Words[D.Global(14)] := v29;
    v30 := D.ExternalWord(D.Target(7),2);
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := LongInt(Cardinal(v31) shl (3 and 31));
    v33 := LongInt(Int64(v30) + (v32));
    v34 := D.Words[D.Check(Int64(v33)+6)];
    D.Words[D.Global(16)] := v34;
    v35 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v35);
    PC := 2236;
    D.Enter(14,D.Frame^);
    Exit;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2238;
    D.Enter(11,D.Frame^);
    Exit;
  B2238:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2239;
  begin
    case PC of
      2239: goto B2239;
    else D.Trap('invalid continuation') end;
  B2239:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(10)] := 12;
    D.Words[D.Global(24)] := 0;
    D.Words[D.Global(21)] := 0;
    D.Words[D.Global(22)] := 0;
    D.Words[D.Global(17)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    120..120: Routine1;
    130..130: Routine2;
    143..143: Routine3;
    160..160: Routine4;
    177..177: Routine5;
    194..194: Routine6;
    206..206: Routine7;
    220..220: Routine8;
    238..430: Routine14;
    433..524: Routine10;
    525..620: Routine15;
    621..632: Routine16;
    634..645: Routine17;
    647..1383: Routine18;
    1384..1406: Routine19;
    1407..1473: Routine20;
    1474..1487: Routine21;
    1501..1514: Routine22;
    1526..1611: Routine23;
    1612..1687: Routine24;
    1688..1701: Routine25;
    1712..1771: Routine26;
    1772..1824: Routine27;
    1825..1870: Routine28;
    1871..1909: Routine29;
    1910..1985: Routine11;
    1986..2084: Routine12;
    2085..2170: Routine13;
    2171..2238: Routine9;
    2239..2239: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
