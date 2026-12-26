unit ExAot833_cnv;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped.1/cnv.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init833(var Image: TCodeModule);
procedure Run833(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init833(var Image: TCodeModule);
  const DataBytes: array[0..103] of Byte = (
    99,110,118,0,116,121,112,58,32,37,49,53,115,92,114,0,99,104,112,58,32,37,49,53,115,92,114,0,115,105,103,58,
    32,37,49,53,115,92,114,0,0,0,0,0,117,115,97,103,101,58,32,99,110,118,32,109,111,100,101,108,0,0,0,0,
    231,1,0,0,24,0,0,0,79,0,0,0,162,0,0,0,24,1,0,0,115,1,0,0,6,0,0,0,0,5,0,0,
    4,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'cnv'; Path := Name+'.pas';
    Pool := 16; Procs := 6; Code := Procs;
    Multi := 2; Extra := 1284;
    Globals := 16; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 845;
    Imports[1].Target := 853;
    Imports[2].Target := 847;
    Imports[3].Target := 425;
    Imports[4].Target := 620;
    Imports[5].Target := 423;
    Imports[6].Target := 55;
  end end;

procedure Run833(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B24, B35, B38, B46, B51;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      24: goto B24;
      35: goto B35;
      38: goto B38;
      46: goto B46;
      51: goto B51;
    else D.Trap('invalid continuation') end;
  B24:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 2);
    if v5=0 then begin D.Step(38); goto B38 end else begin D.Step(35); goto B35 end;
  B35:
    D.Trap('TRAP 72');
    Exit;
  B38:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(51); goto B51 end else begin D.Step(46); goto B46 end;
  B46:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Global(5)] := v3;
    begin D.Step(51); goto B51 end;
  B51:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*5);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+2)] := 2147483520;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+3)] := 0;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    D.Words[D.Check(Int64(v12)+4)] := v14;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B79, B92, B93, B107, B121, B128, B161;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      79: goto B79;
      92: goto B92;
      93: goto B93;
      107: goto B107;
      121: goto B121;
      128: goto B128;
      161: goto B161;
    else D.Trap('invalid continuation') end;
  B79:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 4);
    if v5=0 then begin D.Step(93); goto B93 end else begin D.Step(92); goto B92 end;
  B92:
    D.ReturnFrame();
    Exit;
  B93:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 107;
    D.Invoke(D.Target(5),1);
    Exit;
  B107:
    D.Release(1);
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Token(0,1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 121;
    D.Invoke(D.Target(2),5);
    Exit;
  B121:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 128;
    D.Invoke(D.Target(3),5);
    Exit;
  B128:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (3));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (11));
    D.ForwardWords(v8,v10,4);
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+7)] := 0;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+8)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (10));
    v15 := D.Words[D.Global(6)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+9)];
    v18 := LongInt(Int64(v17) * (5));
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v18);
    PC := 161;
    D.Invoke(D.Target(6),1);
    Exit;
  B161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B162, B177, B178, B192, B208, B226, B235, B244, B249, B252, B259;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      162: goto B162;
      177: goto B177;
      178: goto B178;
      192: goto B192;
      208: goto B208;
      226: goto B226;
      235: goto B235;
      244: goto B244;
      249: goto B249;
      252: goto B252;
      259: goto B259;
    else D.Trap('invalid continuation') end;
  B162:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(178); goto B178 end else begin D.Step(177); goto B177 end;
  B177:
    D.ReturnFrame();
    Exit;
  B178:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 192;
    D.Invoke(D.Target(5),1);
    Exit;
  B192:
    D.Release(1);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(244); goto B244 end else begin D.Step(208); goto B208 end;
  B208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>65535) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := LongInt(Int64(v7) + (3));
    D.CompareText(v3,v8,v9,v10);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(235); goto B235 end else begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(208); goto B208 end else begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(252); goto B252 end else begin D.Step(249); goto B249 end;
  B249:
    D.Trap('TRAP 72');
    Exit;
  B252:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 259;
    D.Invoke(D.Target(3),4);
    Exit;
  B259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v12) + (11));
    D.ForwardWords(v11,v13,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B280, B293, B296, B310, B328, B333, B336, B345, B354, B359, B362, B370;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      280: goto B280;
      293: goto B293;
      296: goto B296;
      310: goto B310;
      328: goto B328;
      333: goto B333;
      336: goto B336;
      345: goto B345;
      354: goto B354;
      359: goto B359;
      362: goto B362;
      370: goto B370;
    else D.Trap('invalid continuation') end;
  B280:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(296); goto B296 end else begin D.Step(293); goto B293 end;
  B293:
    D.Trap('TRAP 72');
    Exit;
  B296:
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(354); goto B354 end else begin D.Step(310); goto B310 end;
  B310:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>65535) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := LongInt(Int64(v7) + (4));
    D.CompareText(v3,v8,v9,v10);
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(345); goto B345 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(336); goto B336 end else begin D.Step(333); goto B333 end;
  B333:
    D.Trap('TRAP 72');
    Exit;
  B336:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(310); goto B310 end else begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(362); goto B362 end else begin D.Step(359); goto B359 end;
  B359:
    D.Trap('TRAP 72');
    Exit;
  B362:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 370;
    D.Invoke(D.Target(3),6);
    Exit;
  B370:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B371, B382, B383, B397, B405, B411, B419, B430, B439, B444, B450, B455, B461, B466, B486;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      371: goto B371;
      382: goto B382;
      383: goto B383;
      397: goto B397;
      405: goto B405;
      411: goto B411;
      419: goto B419;
      430: goto B430;
      439: goto B439;
      444: goto B444;
      450: goto B450;
      455: goto B455;
      461: goto B461;
      466: goto B466;
      486: goto B486;
    else D.Trap('invalid continuation') end;
  B371:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(383); goto B383 end else begin D.Step(382); goto B382 end;
  B382:
    D.ReturnFrame();
    Exit;
  B383:
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 397;
    D.Invoke(D.Target(5),1);
    Exit;
  B397:
    D.Release(1);
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 405;
    D.Invoke(D.Target(3),2);
    Exit;
  B405:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(419); goto B419 end else begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    begin D.Step(430); goto B430 end;
  B419:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v3) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v5)+3)] := v8;
    begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord((Cardinal(0)<32) and Odd(Cardinal(v3) shr (0 and 31)));
    if v4=0 then begin D.Step(444); goto B444 end else begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(455); goto B455 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 1);
    begin D.Step(455); goto B455 end;
  B455:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(466); goto B466 end else begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.ForwardWords(v2,v4,4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Token(0,4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 486;
    D.Invoke(D.Target(2),5);
    Exit;
  B486:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B487, B498, B506, B517, B520, B525, B531, B558, B568, B578, B584;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      487: goto B487;
      498: goto B498;
      506: goto B506;
      517: goto B517;
      520: goto B520;
      525: goto B525;
      531: goto B531;
      558: goto B558;
      568: goto B568;
      578: goto B578;
      584: goto B584;
    else D.Trap('invalid continuation') end;
  B487:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 498;
    D.Invoke(D.Target(7),1);
    Exit;
  B498:
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+10;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(520); goto B520 end else begin D.Step(506); goto B506 end;
  B506:
    v1 := D.Pool()+11;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 517;
    D.Invoke(D.Target(5),1);
    Exit;
  B517:
    D.Finished^ := True;
    Exit;
  B520:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 525;
    D.Invoke(D.Target(4),1);
    Exit;
  B525:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := D.Global(3);
    D.ResultWord(v2);
    PC := 531;
    D.Invoke(D.Target(3),1);
    Exit;
  B531:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Global(4)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+10)] := v6;
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(Int64(v7)+11)] := v9;
    v10 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v10)+12)] := 3;
    v11 := D.Words[D.Global(2)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Token(0,2);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(0);
    PC := 558;
    D.Invoke(D.Target(2),5);
    Exit;
  B558:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 568;
    D.Invoke(D.Target(2),5);
    Exit;
  B568:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 578;
    D.Invoke(D.Target(2),5);
    Exit;
  B578:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 584;
    D.Invoke(D.Target(3),9);
    Exit;
  B584:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..51: Routine1;
    79..161: Routine2;
    162..259: Routine3;
    280..370: Routine4;
    371..486: Routine5;
    487..584: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
