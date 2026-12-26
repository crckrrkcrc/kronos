unit ExAot249_pedChipType;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/pedChipType.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init249(var Image: TCodeModule);
procedure Run249(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init249(var Image: TCodeModule);
  const DataBytes: array[0..99] of Byte = (
    112,101,100,67,104,105,112,84,121,112,101,0,90,1,0,0,120,1,0,0,135,1,0,0,150,1,0,0,166,1,0,0,
    240,1,0,0,183,1,0,0,200,1,0,0,207,2,0,0,48,0,0,0,122,0,0,0,77,0,0,0,90,0,0,0,
    131,2,0,0,241,1,0,0,156,2,0,0,199,2,0,0,99,0,0,0,203,0,0,0,155,0,0,0,3,0,0,0,
    4,0,0,0);

  begin with Image do begin
    Name := 'pedChipType'; Path := Name+'.pas';
    Pool := 11; Procs := 12; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 13; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 248;
    Imports[1].Target := 0;
    Imports[2].Target := 245;
    Imports[3].Target := 55;
    Imports[4].Target := 241;
  end end;

procedure Run249(var PC: Integer; const D: TDirectContext);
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
  label B203, B216, B220, B231, B245, B265, B273, B285, B289, B299, B309, B314, B325, B343, B346, B354, B361, B368, B375, B376, B383, B390, B391, B398, B405, B406, B413, B421, B422, B430, B438, B439, B447, B455, B456, B463, B470, B477, B484, B491, B492, B496;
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
      343: goto B343;
      346: goto B346;
      354: goto B354;
      361: goto B361;
      368: goto B368;
      375: goto B375;
      376: goto B376;
      383: goto B383;
      390: goto B390;
      391: goto B391;
      398: goto B398;
      405: goto B405;
      406: goto B406;
      413: goto B413;
      421: goto B421;
      422: goto B422;
      430: goto B430;
      438: goto B438;
      439: goto B439;
      447: goto B447;
      455: goto B455;
      456: goto B456;
      463: goto B463;
      470: goto B470;
      477: goto B477;
      484: goto B484;
      491: goto B491;
      492: goto B492;
      496: goto B496;
    else D.Trap('invalid continuation') end;
  B203:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+3;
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
    D.Invoke(D.Target(5),1);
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
    if v3=0 then begin D.Step(325); goto B325 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Global(4);
    v2 := D.Global(5);
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 325;
    D.Invoke(D.Target(5),3);
    Exit;
  B325:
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
    if v9=0 then begin D.Step(492); goto B492 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B346:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 354;
    D.Enter(11,D.Frame^);
    Exit;
  B354:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 361;
    D.Enter(10,D.Frame^);
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 368;
    D.Enter(10,D.Frame^);
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (5));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 375;
    D.Enter(10,D.Frame^);
    Exit;
  B375:
    D.ReturnFrame();
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 383;
    D.Enter(10,D.Frame^);
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 390;
    D.Enter(10,D.Frame^);
    Exit;
  B390:
    D.ReturnFrame();
    Exit;
  B391:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 398;
    D.Enter(10,D.Frame^);
    Exit;
  B398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 405;
    D.Enter(10,D.Frame^);
    Exit;
  B405:
    D.ReturnFrame();
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 413;
    D.Enter(10,D.Frame^);
    Exit;
  B413:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 421;
    D.Enter(11,D.Frame^);
    Exit;
  B421:
    D.ReturnFrame();
    Exit;
  B422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 430;
    D.Enter(11,D.Frame^);
    Exit;
  B430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 438;
    D.Enter(11,D.Frame^);
    Exit;
  B438:
    D.ReturnFrame();
    Exit;
  B439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 447;
    D.Enter(11,D.Frame^);
    Exit;
  B447:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 455;
    D.Enter(11,D.Frame^);
    Exit;
  B455:
    D.ReturnFrame();
    Exit;
  B456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 463;
    D.Enter(10,D.Frame^);
    Exit;
  B463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 470;
    D.Enter(10,D.Frame^);
    Exit;
  B470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (3));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 477;
    D.Enter(10,D.Frame^);
    Exit;
  B477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 484;
    D.Enter(10,D.Frame^);
    Exit;
  B484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (5));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 491;
    D.Enter(10,D.Frame^);
    Exit;
  B491:
    D.ReturnFrame();
    Exit;
  B492:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B496:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B497, B512, B516, B518, B523, B529, B533, B544, B555, B573, B575, B591, B595, B604, B613, B617, B621, B630, B637, B641;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      497: goto B497;
      512: goto B512;
      516: goto B516;
      518: goto B518;
      523: goto B523;
      529: goto B529;
      533: goto B533;
      544: goto B544;
      555: goto B555;
      573: goto B573;
      575: goto B575;
      591: goto B591;
      595: goto B595;
      604: goto B604;
      613: goto B613;
      617: goto B617;
      621: goto B621;
      630: goto B630;
      637: goto B637;
      641: goto B641;
    else D.Trap('invalid continuation') end;
  B497:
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
    PC := 512;
    D.Enter(2,D.Frame^);
    Exit;
  B512:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(518); goto B518 end else begin D.Step(516); goto B516 end;
  B516:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 523;
    D.Invoke(D.Target(1),12);
    Exit;
  B523:
    D.Words[D.Global(6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 529;
    D.Invoke(D.Target(3),1);
    Exit;
  B529:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    if v1=0 then begin D.Step(617); goto B617 end else begin D.Step(533); goto B533 end;
  B533:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(604); goto B604 end else begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := Ord(v5 = 5);
    if v6=0 then begin D.Step(575); goto B575 end else begin D.Step(555); goto B555 end;
  B555:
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
    PC := 573;
    D.Invoke(D.Target(5),2);
    Exit;
  B573:
    begin D.Step(595); goto B595 end;
  B575:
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
    PC := 591;
    D.Invoke(D.Target(1),9);
    Exit;
  B591:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 595;
    D.Invoke(D.Target(5),2);
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(544); goto B544 end else begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Global(4);
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 613;
    D.Invoke(D.Target(5),3);
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 617;
    D.Invoke(D.Target(3),4);
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 621;
    D.Enter(10,D.Frame^);
    Exit;
  B621:
    v1 := D.Global(4);
    v2 := D.Global(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 630;
    D.Invoke(D.Target(5),3);
    Exit;
  B630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 637;
    D.Invoke(D.Target(1),3);
    Exit;
  B637:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 641;
    D.Invoke(D.Target(3),2);
    Exit;
  B641:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B643, B653, B657, B659, B666;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      643: goto B643;
      653: goto B653;
      657: goto B657;
      659: goto B659;
      666: goto B666;
    else D.Trap('invalid continuation') end;
  B643:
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
    PC := 653;
    D.Enter(2,D.Frame^);
    Exit;
  B653:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(659); goto B659 end else begin D.Step(657); goto B657 end;
  B657:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 666;
    D.Invoke(D.Target(1),3);
    Exit;
  B666:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B668, B678, B682, B684, B688, B697;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      668: goto B668;
      678: goto B678;
      682: goto B682;
      684: goto B684;
      688: goto B688;
      697: goto B697;
    else D.Trap('invalid continuation') end;
  B668:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 678;
    D.Invoke(D.Target(1),7);
    Exit;
  B678:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(684); goto B684 end else begin D.Step(682); goto B682 end;
  B682:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B684:
    D.ResultWord(2);
    PC := 688;
    D.Invoke(D.Target(1),10);
    Exit;
  B688:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 697;
    D.Invoke(D.Target(1),6);
    Exit;
  B697:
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
  label B711, B718;
  var v1, v2: LongInt;
  begin
    case PC of
      711: goto B711;
      718: goto B718;
    else D.Trap('invalid continuation') end;
  B711:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Trap('TRAP 70');
    Exit;
  B718:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B719;
  var v1: LongInt;
  begin
    case PC of
      719: goto B719;
    else D.Trap('invalid continuation') end;
  B719:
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
    203..496: Routine10;
    497..641: Routine6;
    643..666: Routine5;
    668..697: Routine7;
    711..718: Routine8;
    719..719: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
