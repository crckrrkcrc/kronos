unit ExAot411_pedChipType;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/pedChipType.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init411(var Image: TCodeModule);
procedure Run411(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init411(var Image: TCodeModule);
  const DataBytes: array[0..147] of Byte = (
    112,101,100,67,104,105,112,84,121,112,101,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,
    211,203,193,209,32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,110,1,0,0,
    140,1,0,0,155,1,0,0,170,1,0,0,186,1,0,0,4,2,0,0,203,1,0,0,220,1,0,0,231,2,0,0,
    48,0,0,0,122,0,0,0,77,0,0,0,90,0,0,0,155,2,0,0,5,2,0,0,180,2,0,0,223,2,0,0,
    99,0,0,0,203,0,0,0,155,0,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pedChipType'; Path := Name+'.pas';
    Pool := 23; Procs := 12; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 13; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 408;
    Imports[1].Target := 0;
    Imports[2].Target := 403;
    Imports[3].Target := 55;
    Imports[4].Target := 399;
  end end;

procedure Run411(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B48, B62;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      48: goto B48;
      62: goto B62;
    else D.Trap('invalid continuation') end;
  B48:
    D.Reserve(3);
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
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.ResultWord(4);
    PC := 62;
    D.Invoke(D.Target(1),10);
    Exit;
  B62:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (4));
    v6 := SarLongInt(v5,2 and 31);
    D.ForwardWords(v2,v3,v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B77, B89;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      77: goto B77;
      89: goto B89;
    else D.Trap('invalid continuation') end;
  B77:
    D.Reserve(3);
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
    D.Trap('TRAP 70');
    Exit;
  B89:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B90, B98;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      90: goto B90;
      98: goto B98;
    else D.Trap('invalid continuation') end;
  B90:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Trap('TRAP 70');
    Exit;
  B98:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B99, B110, B111, B119, B121;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      99: goto B99;
      110: goto B110;
      111: goto B111;
      119: goto B119;
      121: goto B121;
    else D.Trap('invalid continuation') end;
  B99:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 4);
    if v5=0 then begin D.Step(111); goto B111 end else begin D.Step(110); goto B110 end;
  B110:
    D.ReturnFrame();
    Exit;
  B111:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(3)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(121); goto B121 end else begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(121); goto B121 end;
  B121:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B122, B153;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      122: goto B122;
      153: goto B153;
    else D.Trap('invalid continuation') end;
  B122:
    D.Reserve(3);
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
    v8 := D.Words[D.Global(3)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := LongInt(Int64(v10) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ForwardWords(v8,v9,v12);
    D.Words[D.Global(2)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Token(0,9);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(0);
    PC := 153;
    D.Invoke(D.Target(1),5);
    Exit;
  B153:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B155, B165, B171, B179, B184, B187, B193, B202;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      155: goto B155;
      165: goto B165;
      171: goto B171;
      179: goto B179;
      184: goto B184;
      187: goto B187;
      193: goto B193;
      202: goto B202;
    else D.Trap('invalid continuation') end;
  B155:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 165;
    D.Invoke(D.Target(1),1);
    Exit;
  B165:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 171;
    D.Invoke(D.Target(1),8);
    Exit;
  B171:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(202); goto B202 end else begin D.Step(179); goto B179 end;
  B179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 184;
    D.Invoke(D.Target(1),7);
    Exit;
  B184:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 187;
    D.Enter(10,D.Frame^);
    Exit;
  B187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 193;
    D.Invoke(D.Target(1),6);
    Exit;
  B193:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(179); goto B179 end else begin D.Step(202); goto B202 end;
  B202:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B203, B216, B220, B231, B245, B265, B273, B285, B289, B299, B309, B314, B325, B328, B340, B345, B363, B366, B374, B381, B388, B395, B396, B403, B410, B411, B418, B425, B426, B433, B441, B442, B450, B458, B459, B467, B475, B476, B483, B490, B497, B504, B511, B512, B516;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      203: goto B203;
      216: goto B216;
      220: goto B220;
      231: goto B231;
      245: goto B245;
      265: goto B265;
      273: goto B273;
      285: goto B285;
      289: goto B289;
      299: goto B299;
      309: goto B309;
      314: goto B314;
      325: goto B325;
      328: goto B328;
      340: goto B340;
      345: goto B345;
      363: goto B363;
      366: goto B366;
      374: goto B374;
      381: goto B381;
      388: goto B388;
      395: goto B395;
      396: goto B396;
      403: goto B403;
      410: goto B410;
      411: goto B411;
      418: goto B418;
      425: goto B425;
      426: goto B426;
      433: goto B433;
      441: goto B441;
      442: goto B442;
      450: goto B450;
      458: goto B458;
      459: goto B459;
      467: goto B467;
      475: goto B475;
      476: goto B476;
      483: goto B483;
      490: goto B490;
      497: goto B497;
      504: goto B504;
      511: goto B511;
      512: goto B512;
      516: goto B516;
    else D.Trap('invalid continuation') end;
  B203:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+15;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(220); goto B220 end else begin D.Step(216); goto B216 end;
  B216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B220:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and not (255);
    v4 := SarLongInt(v3,8 and 31);
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(245); goto B245 end else begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and not (255);
    v6 := SarLongInt(v5,8 and 31);
    v7 := D.Words[D.Global(5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v2)+(v6))];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    D.ReturnFrame();
    Exit;
  B245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(6)];
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Bytes[D.ByteIndex(v8,0)];
    v10 := Ord(v9 <> 5);
    if v10=0 then begin D.Step(289); goto B289 end else begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    D.ResultWord(v3);
    PC := 273;
    D.Invoke(D.Target(1),10);
    Exit;
  B273:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Bytes[D.ByteIndex(v7,0)];
    D.ResultWord(v8);
    PC := 285;
    D.Invoke(D.Target(1),9);
    Exit;
  B285:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.ForwardWords(v4,v3,v2);
    begin D.Step(309); goto B309 end;
  B289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) * (3));
    v5 := LongInt(Int64(3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 299;
    D.Invoke(D.Target(5),4);
    Exit;
  B299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) * (3));
    v7 := LongInt(Int64(3) + (v6));
    D.ForwardWords(v2,v3,v7);
    begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(345); goto B345 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(5)];
    v5 := D.Check(Int64(v4)+17);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 325;
    D.Invoke(D.Target(5),6);
    Exit;
  B325:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(340); goto B340 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Pool()+3;
    D.ForwardWords(v1,v2,12);
    D.ResultWord(3);
    PC := 340;
    D.Invoke(D.Target(3),4);
    Exit;
  B340:
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],16);
    begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    v6 := D.Global(6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Bytes[D.ByteIndex(v7,0)];
    v9 := Ord((v8>=0) and (v8<=7));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(512); goto B512 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B366:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 374;
    D.Enter(11,D.Frame^);
    Exit;
  B374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 381;
    D.Enter(10,D.Frame^);
    Exit;
  B381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 388;
    D.Enter(10,D.Frame^);
    Exit;
  B388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (5));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 395;
    D.Enter(10,D.Frame^);
    Exit;
  B395:
    D.ReturnFrame();
    Exit;
  B396:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 403;
    D.Enter(10,D.Frame^);
    Exit;
  B403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 410;
    D.Enter(10,D.Frame^);
    Exit;
  B410:
    D.ReturnFrame();
    Exit;
  B411:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 418;
    D.Enter(10,D.Frame^);
    Exit;
  B418:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 425;
    D.Enter(10,D.Frame^);
    Exit;
  B425:
    D.ReturnFrame();
    Exit;
  B426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 433;
    D.Enter(10,D.Frame^);
    Exit;
  B433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 441;
    D.Enter(11,D.Frame^);
    Exit;
  B441:
    D.ReturnFrame();
    Exit;
  B442:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 450;
    D.Enter(11,D.Frame^);
    Exit;
  B450:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 458;
    D.Enter(11,D.Frame^);
    Exit;
  B458:
    D.ReturnFrame();
    Exit;
  B459:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 467;
    D.Enter(11,D.Frame^);
    Exit;
  B467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 475;
    D.Enter(11,D.Frame^);
    Exit;
  B475:
    D.ReturnFrame();
    Exit;
  B476:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 483;
    D.Enter(10,D.Frame^);
    Exit;
  B483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 490;
    D.Enter(10,D.Frame^);
    Exit;
  B490:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 497;
    D.Enter(10,D.Frame^);
    Exit;
  B497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 504;
    D.Enter(10,D.Frame^);
    Exit;
  B504:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (5));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 511;
    D.Enter(10,D.Frame^);
    Exit;
  B511:
    D.ReturnFrame();
    Exit;
  B512:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B516:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B517, B532, B536, B538, B543, B549, B553, B564, B575, B593, B595, B611, B615, B624, B632, B639, B643, B651, B661, B665;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      517: goto B517;
      532: goto B532;
      536: goto B536;
      538: goto B538;
      543: goto B543;
      549: goto B549;
      553: goto B553;
      564: goto B564;
      575: goto B575;
      593: goto B593;
      595: goto B595;
      611: goto B611;
      615: goto B615;
      624: goto B624;
      632: goto B632;
      639: goto B639;
      643: goto B643;
      651: goto B651;
      661: goto B661;
      665: goto B665;
    else D.Trap('invalid continuation') end;
  B517:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (11));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(15);
    D.ResultWord(v6);
    PC := 532;
    D.Enter(2,D.Frame^);
    Exit;
  B532:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(538); goto B538 end else begin D.Step(536); goto B536 end;
  B536:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 543;
    D.Invoke(D.Target(1),12);
    Exit;
  B543:
    D.Words[D.Global(6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 549;
    D.Invoke(D.Target(3),1);
    Exit;
  B549:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(639); goto B639 end else begin D.Step(553); goto B553 end;
  B553:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(624); goto B624 end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(595); goto B595 end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Global(5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v6))];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) * (3));
    v11 := LongInt(Int64(v10) + (3));
    D.ResultWord(v4);
    D.ResultWord(v11);
    PC := 593;
    D.Invoke(D.Target(5),5);
    Exit;
  B593:
    begin D.Step(615); goto B615 end;
  B595:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Global(5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v6))];
    v9 := D.Bytes[D.ByteIndex(v8,0)];
    D.ResultWord(v9);
    PC := 611;
    D.Invoke(D.Target(1),9);
    Exit;
  B611:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 615;
    D.Invoke(D.Target(5),5);
    Exit;
  B615:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(564); goto B564 end else begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 632;
    D.Invoke(D.Target(5),5);
    Exit;
  B632:
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    PC := 639;
    D.Invoke(D.Target(3),4);
    Exit;
  B639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 643;
    D.Enter(10,D.Frame^);
    Exit;
  B643:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 651;
    D.Invoke(D.Target(5),5);
    Exit;
  B651:
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 661;
    D.Invoke(D.Target(1),3);
    Exit;
  B661:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 665;
    D.Invoke(D.Target(3),2);
    Exit;
  B665:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B667, B677, B681, B683, B690;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      667: goto B667;
      677: goto B677;
      681: goto B681;
      683: goto B683;
      690: goto B690;
    else D.Trap('invalid continuation') end;
  B667:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(15);
    D.ResultWord(v5);
    PC := 677;
    D.Enter(2,D.Frame^);
    Exit;
  B677:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(683); goto B683 end else begin D.Step(681); goto B681 end;
  B681:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 690;
    D.Invoke(D.Target(1),3);
    Exit;
  B690:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B692, B702, B706, B708, B712, B721;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      692: goto B692;
      702: goto B702;
      706: goto B706;
      708: goto B708;
      712: goto B712;
      721: goto B721;
    else D.Trap('invalid continuation') end;
  B692:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 702;
    D.Invoke(D.Target(1),7);
    Exit;
  B702:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(708); goto B708 end else begin D.Step(706); goto B706 end;
  B706:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B708:
    D.ResultWord(2);
    PC := 712;
    D.Invoke(D.Target(1),10);
    Exit;
  B712:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 721;
    D.Invoke(D.Target(1),6);
    Exit;
  B721:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B735, B742;
  var v1, v2: LongInt;
  begin
    case PC of
      735: goto B735;
      742: goto B742;
    else D.Trap('invalid continuation') end;
  B735:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Trap('TRAP 70');
    Exit;
  B742:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B743;
  var v1: LongInt;
  begin
    case PC of
      743: goto B743;
    else D.Trap('invalid continuation') end;
  B743:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(5)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    48..62: Routine1;
    77..89: Routine3;
    90..98: Routine4;
    99..121: Routine9;
    122..153: Routine2;
    155..202: Routine11;
    203..516: Routine10;
    517..665: Routine6;
    667..690: Routine5;
    692..721: Routine7;
    735..742: Routine8;
    743..743: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
