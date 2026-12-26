unit ExAot591_inVars;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86/inVars.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init591(var Image: TCodeModule);
procedure Run591(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init591(var Image: TCodeModule);
  const DataBytes: array[0..535] of Byte = (
    105,110,86,97,114,115,0,0,112,97,110,105,99,58,32,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,
    0,0,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,65,68,82,58,32,105,108,108,
    101,103,97,108,32,112,97,114,97,109,101,116,101,114,0,0,117,110,114,101,97,108,105,122,101,100,0,0,83,73,71,78,
    58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,251,2,0,0,26,3,0,0,243,2,0,0,26,3,0,0,
    26,3,0,0,26,3,0,0,26,3,0,0,188,2,0,0,221,2,0,0,225,2,0,0,199,2,0,0,210,2,0,0,
    227,2,0,0,26,3,0,0,223,2,0,0,3,3,0,0,233,2,0,0,237,2,0,0,239,2,0,0,255,2,0,0,
    5,3,0,0,235,2,0,0,241,2,0,0,1,3,0,0,229,2,0,0,231,2,0,0,26,3,0,0,26,3,0,0,
    26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,19,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,
    26,3,0,0,26,3,0,0,23,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,
    26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,
    26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,
    26,3,0,0,11,3,0,0,7,3,0,0,26,3,0,0,26,3,0,0,26,3,0,0,15,3,0,0,247,2,0,0,
    85,3,0,0,89,3,0,0,87,3,0,0,91,3,0,0,107,3,0,0,113,3,0,0,115,3,0,0,117,3,0,0,
    145,3,0,0,145,3,0,0,145,3,0,0,145,3,0,0,145,3,0,0,119,3,0,0,126,3,0,0,133,3,0,0,
    145,3,0,0,140,3,0,0,142,3,0,0,147,3,0,0,141,0,0,0,214,1,0,0,147,1,0,0,78,1,0,0,
    5,1,0,0,191,0,0,0,20,2,0,0,70,2,0,0,58,2,0,0,39,2,0,0,131,2,0,0,142,2,0,0,
    153,2,0,0,65,3,0,0,68,0,0,0,40,3,0,0,2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inVars'; Path := Name+'.pas';
    Pool := 115; Procs := 17; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 31; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 234;
    Imports[2].Target := 231;
    Imports[3].Target := 226;
    Imports[4].Target := 227;
    Imports[5].Target := 862;
  end end;

procedure Run591(var PC: Integer; const D: TDirectContext);
  procedure Routine15;
  label B68, B78, B84, B88, B90, B110, B114, B134, B136, B140;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      68: goto B68;
      78: goto B78;
      84: goto B84;
      88: goto B88;
      90: goto B90;
      110: goto B110;
      114: goto B114;
      134: goto B134;
      136: goto B136;
      140: goto B140;
    else D.Trap('invalid continuation') end;
  B68:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(88); goto B88 end end else begin D.Step(78); goto B78 end;
  B78:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(88); goto B88 end end else begin D.Step(84); goto B84 end;
  B84:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(88); goto B88 end;
  B88:
    v1 := D.Argument();
    if v1=0 then begin D.Step(114); goto B114 end else begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Words[D.Global(23)];
    v2 := SarLongInt(v1,12 and 31);
    D.Store(v2);
    v3 := D.Words[D.Global(23)];
    v4 := v3 and (4095);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.ExternalWord(D.Target(2),10);
    D.Store(v9);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 110;
    D.IndirectCall();
    Exit;
  B110:
    D.Release(1);
    begin D.Step(136); goto B136 end;
  B114:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := SarLongInt(v2,12 and 31);
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := v5 and (4095);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.ExternalWord(D.Target(2),10);
    D.Store(v11);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 134;
    D.IndirectCall();
    Exit;
  B134:
    D.Release(1);
    begin D.Step(136); goto B136 end;
  B136:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B140:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B141, B149, B162;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      141: goto B141;
      149: goto B149;
      162: goto B162;
    else D.Trap('invalid continuation') end;
  B141:
    D.Reserve(1);
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(162); goto B162 end else begin D.Step(149); goto B149 end;
  B149:
    v1 := D.Global(9);
    v2 := D.Global(10);
    v3 := D.Words[D.Global(19)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 162;
    D.Invoke(D.Target(3),10);
    Exit;
  B162:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Global(10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+3)] := 0;
    v9 := D.Global(19);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Global(19)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B191, B200, B213;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      191: goto B191;
      200: goto B200;
      213: goto B213;
    else D.Trap('invalid continuation') end;
  B191:
    D.Reserve(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(18)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(213); goto B213 end else begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Global(17);
    v2 := D.Global(18);
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(40);
    PC := 213;
    D.Invoke(D.Target(3),10);
    Exit;
  B213:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(18)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*10);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 5;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+4)] := 5;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+6)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+7)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+8)] := 1;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+9)] := 4;
    v14 := D.Global(22);
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Global(22)];
    v16 := LongInt(Int64(v15) - (1));
    D.ResultWord(v16);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B261, B273, B286, B299, B326;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      261: goto B261;
      273: goto B273;
      286: goto B286;
      299: goto B299;
      326: goto B326;
    else D.Trap('invalid continuation') end;
  B261:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(286); goto B286 end else begin D.Step(273); goto B273 end;
  B273:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(8);
    PC := 286;
    D.Invoke(D.Target(3),10);
    Exit;
  B286:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(326); goto B326 end else begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(4)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v7));
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(299); goto B299 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B334, B342, B345, B354, B367, B380, B395;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      334: goto B334;
      342: goto B342;
      345: goto B345;
      354: goto B354;
      367: goto B367;
      380: goto B380;
      395: goto B395;
    else D.Trap('invalid continuation') end;
  B334:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(345); goto B345 end else begin D.Step(342); goto B342 end;
  B342:
    D.Trap('TRAP 72');
    Exit;
  B345:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(367); goto B367 end else begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Global(6);
    v2 := D.Global(7);
    v3 := D.Words[D.Global(8)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 367;
    D.Invoke(D.Target(3),10);
    Exit;
  B367:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(395); goto B395 end else begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(380); goto B380 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B403, B411, B423, B434;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      403: goto B403;
      411: goto B411;
      423: goto B423;
      434: goto B434;
    else D.Trap('invalid continuation') end;
  B403:
    D.Reserve(1);
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(434); goto B434 end else begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Global(13);
    v2 := D.Global(14);
    v3 := D.Words[D.Global(21)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 423;
    D.Invoke(D.Target(3),10);
    Exit;
  B423:
    v1 := D.Global(15);
    v2 := D.Global(16);
    v3 := D.Words[D.Global(14)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 434;
    D.Invoke(D.Target(3),10);
    Exit;
  B434:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Global(14)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+2)] := 0;
    v9 := D.Words[D.Global(15)];
    v10 := D.Words[D.Global(21)];
    v11 := D.Words[D.Global(16)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := -(1);
    D.Words[D.Check(Int64(v9)+(v10))] := v12;
    v13 := D.Global(21);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Global(21)];
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B470, B478, B491;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      470: goto B470;
      478: goto B478;
      491: goto B491;
    else D.Trap('invalid continuation') end;
  B470:
    D.Reserve(1);
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(491); goto B491 end else begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Global(11);
    v2 := D.Global(12);
    v3 := D.Words[D.Global(20)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(32);
    PC := 491;
    D.Invoke(D.Target(3),10);
    Exit;
  B491:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Global(12)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (3 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+3)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+4)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+6)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+7)] := 0;
    v13 := D.Global(20);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Global(20)];
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B532, B538, B545, B550;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      532: goto B532;
      538: goto B538;
      545: goto B545;
      550: goto B550;
    else D.Trap('invalid continuation') end;
  B532:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(550); goto B550 end end else begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(550); goto B550 end end else begin D.Step(545); goto B545 end;
  B545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    D.ResultWord(v3);
    begin D.Step(550); goto B550 end;
  B550:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B551, B557, B564, B569;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      551: goto B551;
      557: goto B557;
      564: goto B564;
      569: goto B569;
    else D.Trap('invalid continuation') end;
  B551:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(569); goto B569 end end else begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(569); goto B569 end end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    D.ResultWord(v3);
    begin D.Step(569); goto B569 end;
  B569:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B570, B576, B581;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      570: goto B570;
      576: goto B576;
      581: goto B581;
    else D.Trap('invalid continuation') end;
  B570:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(581); goto B581 end end else begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 25);
    D.ResultWord(v3);
    begin D.Step(581); goto B581 end;
  B581:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B582, B592, B594, B601, B608, B615, B617, B620, B625, B627, B633, B638;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      582: goto B582;
      592: goto B592;
      594: goto B594;
      601: goto B601;
      608: goto B608;
      615: goto B615;
      617: goto B617;
      620: goto B620;
      625: goto B625;
      627: goto B627;
      633: goto B633;
      638: goto B638;
    else D.Trap('invalid continuation') end;
  B582:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(594); goto B594 end else begin D.Step(592); goto B592 end;
  B592:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 21);
    if v3=0 then begin D.Step(617); goto B617 end else begin D.Step(601); goto B601 end;
  B601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 22);
    if v3=0 then begin D.Step(617); goto B617 end else begin D.Step(608); goto B608 end;
  B608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 23);
    if v3=0 then begin D.Step(617); goto B617 end else begin D.Step(615); goto B615 end;
  B615:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(627); goto B627 end else begin D.Step(625); goto B625 end;
  B625:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(638); goto B638 end else begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(620); goto B620 end;
  B638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 10);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B643, B649, B653;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      643: goto B643;
      649: goto B649;
      653: goto B653;
    else D.Trap('invalid continuation') end;
  B643:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(653); goto B653 end end else begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(653); goto B653 end;
  B653:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B654, B660, B664;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      654: goto B654;
      660: goto B660;
      664: goto B664;
    else D.Trap('invalid continuation') end;
  B654:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(664); goto B664 end end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 15);
    D.ResultWord(v3);
    begin D.Step(664); goto B664 end;
  B664:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B665, B677, B687, B697, B700, B711, B722, B733, B735, B737, B739, B741, B743, B745, B747, B749, B751, B753, B755, B758, B759, B762, B763, B766, B767, B769, B771, B773, B775, B778, B779, B782, B783, B786, B787, B790, B791, B793, B794, B804, B807;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      665: goto B665;
      677: goto B677;
      687: goto B687;
      697: goto B697;
      700: goto B700;
      711: goto B711;
      722: goto B722;
      733: goto B733;
      735: goto B735;
      737: goto B737;
      739: goto B739;
      741: goto B741;
      743: goto B743;
      745: goto B745;
      747: goto B747;
      749: goto B749;
      751: goto B751;
      753: goto B753;
      755: goto B755;
      758: goto B758;
      759: goto B759;
      762: goto B762;
      763: goto B763;
      766: goto B766;
      767: goto B767;
      769: goto B769;
      771: goto B771;
      773: goto B773;
      775: goto B775;
      778: goto B778;
      779: goto B779;
      782: goto B782;
      783: goto B783;
      786: goto B786;
      787: goto B787;
      790: goto B790;
      791: goto B791;
      793: goto B793;
      794: goto B794;
      804: goto B804;
      807: goto B807;
    else D.Trap('invalid continuation') end;
  B665:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+28;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(687); goto B687 end else begin D.Step(677); goto B677 end;
  B677:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 687;
    D.Enter(15,D.Frame^);
    Exit;
  B687:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(793); goto B793 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B700:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B711:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B722:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B733:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B735:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B737:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B739:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B741:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B743:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B745:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B747:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B749:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B751:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B753:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B755:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 758;
    D.Enter(13,D.Frame^);
    Exit;
  B758:
    D.ReturnFrame();
    Exit;
  B759:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 762;
    D.Enter(13,D.Frame^);
    Exit;
  B762:
    D.ReturnFrame();
    Exit;
  B763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 766;
    D.Enter(13,D.Frame^);
    Exit;
  B766:
    D.ReturnFrame();
    Exit;
  B767:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B769:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B771:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B773:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B775:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 778;
    D.Enter(13,D.Frame^);
    Exit;
  B778:
    D.ReturnFrame();
    Exit;
  B779:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 782;
    D.Enter(13,D.Frame^);
    Exit;
  B782:
    D.ReturnFrame();
    Exit;
  B783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 786;
    D.Enter(13,D.Frame^);
    Exit;
  B786:
    D.ReturnFrame();
    Exit;
  B787:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 790;
    D.Enter(13,D.Frame^);
    Exit;
  B790:
    D.ReturnFrame();
    Exit;
  B791:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B793:
    v1 := D.Argument();
    begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+23;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 804;
    D.Enter(15,D.Frame^);
    Exit;
  B804:
    D.Trap('TRAP 70');
    Exit;
  B807:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B808, B815, B817, B823, B828, B831;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      808: goto B808;
      815: goto B815;
      817: goto B817;
      823: goto B823;
      828: goto B828;
      831: goto B831;
    else D.Trap('invalid continuation') end;
  B808:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(817); goto B817 end else begin D.Step(815); goto B815 end;
  B815:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(831); goto B831 end else begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 828;
    D.Enter(16,v3);
    Exit;
  B828:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B831:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B833, B850, B853, B855, B857, B859, B871, B873, B875, B878, B881, B883, B885, B887, B891, B894, B898, B901, B905, B908, B910, B912, B913;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      833: goto B833;
      850: goto B850;
      853: goto B853;
      855: goto B855;
      857: goto B857;
      859: goto B859;
      871: goto B871;
      873: goto B873;
      875: goto B875;
      878: goto B878;
      881: goto B881;
      883: goto B883;
      885: goto B885;
      887: goto B887;
      891: goto B891;
      894: goto B894;
      898: goto B898;
      901: goto B901;
      905: goto B905;
      908: goto B908;
      910: goto B910;
      912: goto B912;
      913: goto B913;
    else D.Trap('invalid continuation') end;
  B833:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+96;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (8));
    v6 := Ord((v5>=0) and (v5<=18));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(912); goto B912 end else begin D.Step(850); goto B850 end;
  B850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B853:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B855:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B857:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B859:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(18)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=0 then begin D.Step(873); goto B873 end else begin D.Step(871); goto B871 end;
  B871:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B873:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B875:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 878;
    D.Enter(14,D.Frame^);
    Exit;
  B878:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B881:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B883:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B885:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 891;
    D.Enter(16,D.Frame^);
    Exit;
  B891:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B894:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 898;
    D.Enter(16,D.Frame^);
    Exit;
  B898:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 905;
    D.Enter(16,D.Frame^);
    Exit;
  B905:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B908:
    D.ResultWord(7);
    D.ReturnFrame();
    Exit;
  B910:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B912:
    v1 := D.Argument();
    begin D.Step(913); goto B913 end;
  B913:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B915;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      915: goto B915;
    else D.Trap('invalid continuation') end;
  B915:
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(9)] := 2147483520;
    v3 := -(1);
    D.Words[D.Global(10)] := v3;
    D.Words[D.Global(11)] := 2147483520;
    v4 := -(1);
    D.Words[D.Global(12)] := v4;
    D.Words[D.Global(13)] := 2147483520;
    v5 := -(1);
    D.Words[D.Global(14)] := v5;
    D.Words[D.Global(15)] := 2147483520;
    v6 := -(1);
    D.Words[D.Global(16)] := v6;
    D.Words[D.Global(17)] := 2147483520;
    v7 := -(1);
    D.Words[D.Global(18)] := v7;
    D.Words[D.Global(23)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    68..140: Routine15;
    141..162: Routine1;
    191..213: Routine6;
    261..326: Routine5;
    334..395: Routine4;
    403..434: Routine3;
    470..491: Routine2;
    532..550: Routine7;
    551..569: Routine10;
    570..581: Routine9;
    582..638: Routine8;
    643..653: Routine11;
    654..664: Routine12;
    665..807: Routine13;
    808..831: Routine16;
    833..913: Routine14;
    915..915: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
