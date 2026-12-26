unit ExAot116_IGD480;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drvws/IGD480.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init116(var Image: TCodeModule);
procedure Run116(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init116(var Image: TCodeModule);
  const DataBytes: array[0..307] of Byte = (
    73,71,68,52,56,48,0,0,15,0,0,0,7,0,0,0,11,0,0,0,3,0,0,0,13,0,0,0,5,0,0,0,
    9,0,0,0,1,0,0,0,14,0,0,0,6,0,0,0,10,0,0,0,2,0,0,0,12,0,0,0,4,0,0,0,
    8,0,0,0,0,0,0,0,255,15,0,0,254,15,0,0,239,15,0,0,238,15,0,0,255,14,0,0,254,14,0,0,
    239,14,0,0,238,14,0,0,221,13,0,0,252,15,0,0,207,15,0,0,204,15,0,0,255,12,0,0,252,12,0,0,
    207,12,0,0,204,12,0,0,238,3,0,0,190,3,0,0,193,3,0,0,234,3,0,0,234,3,0,0,234,3,0,0,
    234,3,0,0,196,3,0,0,210,3,0,0,221,3,0,0,224,3,0,0,218,3,0,0,215,3,0,0,45,99,109,97,
    112,0,0,0,115,99,114,48,0,0,0,0,0,0,0,0,115,99,114,48,0,0,0,0,239,3,0,0,44,0,0,0,
    127,0,0,0,178,0,0,0,227,0,0,0,187,1,0,0,92,2,0,0,215,2,0,0,250,2,0,0,29,3,0,0,
    154,3,0,0,14,0,0,0,16,0,0,0,13,0,0,0,16,0,0,0,12,0,0,0,16,0,0,0,11,0,0,0,
    14,0,0,0,4,0,0,0,48,0,0,0,3,0,0,0,15,0,0,0);

  begin with Image do begin
    Name := 'IGD480'; Path := Name+'.pas';
    Pool := 54; Procs := 11; Code := Procs;
    Multi := 6; Extra := 125;
    Globals := 28; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 66;
    Imports[2].Target := 35;
    Imports[3].Target := 68;
    Imports[4].Target := 50;
    Imports[5].Target := 56;
    Imports[6].Target := 0;
    Imports[7].Target := 58;
    Imports[8].Target := 55;
  end end;

procedure Run116(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B44, B78, B86, B102, B113, B120;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      44: goto B44;
      78: goto B78;
      86: goto B86;
      102: goto B102;
      113: goto B113;
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := 15+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Global(10)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Global(3)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    v15 := LongInt(Int64(663) - (v14));
    v16 := LongInt(Cardinal(v15) shl (9 and 31));
    v17 := D.Words[D.Global(3)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    v19 := LongInt(Int64(v16) + (v18));
    v20 := LongInt(Cardinal(v19) shl (10 and 31));
    D.Words[D.Check(D.Frame^+10)] := v20;
    v21 := D.Words[D.Global(7)];
    if v21=0 then begin D.Step(113); goto B113 end else begin D.Step(78); goto B78 end;
  B78:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Mask^;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v1;
    v2 := D.Check(D.Frame^+7);
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v5 := D.Words[D.Global(8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (1);
    if v7=0 then begin D.Step(86); goto B86 end else begin D.Step(102); goto B102 end;
  B102:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v6;
    begin D.Step(120); goto B120 end;
  B113:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v3,v4,v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B127, B133, B138, B145, B156, B159, B172, B177;
  var v1, v2: LongInt;
  begin
    case PC of
      127: goto B127;
      133: goto B133;
      138: goto B138;
      145: goto B145;
      156: goto B156;
      159: goto B159;
      172: goto B172;
      177: goto B177;
    else D.Trap('invalid continuation') end;
  B127:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(5)];
    if v2=0 then begin D.Step(138); goto B138 end else begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 130;
    D.ReturnFrame();
    Exit;
  B138:
    D.Words[D.Global(5)] := 1;
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 145;
    D.Enter(1,D.Frame^);
    Exit;
  B145:
    D.ResultWord(2064384);
    D.ResultWord(32768);
    PC := 156;
    D.Invoke(D.Target(7),3);
    Exit;
  B156:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(172); goto B172 end else begin D.Step(159); goto B159 end;
  B159:
    D.Words[D.Check(D.Frame^+5)] := 1564675;
    v1 := D.Words[D.Check(Int64(1564675)+0)];
    v2 := v1 and not (128);
    D.Words[D.Check(Int64(1564675)+0)] := v2;
    begin D.Step(172); goto B172 end;
  B172:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 177;
    D.Enter(1,D.Frame^);
    Exit;
  B177:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B178, B192, B203, B208, B211, B224;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      178: goto B178;
      192: goto B192;
      203: goto B203;
      208: goto B208;
      211: goto B211;
      224: goto B224;
    else D.Trap('invalid continuation') end;
  B178:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Global(13)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 192;
    D.Enter(1,D.Frame^);
    Exit;
  B192:
    D.ResultWord(2064384);
    D.ResultWord(32768);
    PC := 203;
    D.Invoke(D.Target(7),3);
    Exit;
  B203:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 208;
    D.Enter(1,D.Frame^);
    Exit;
  B208:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(224); goto B224 end else begin D.Step(211); goto B211 end;
  B211:
    D.Words[D.Check(D.Frame^+5)] := 1564675;
    v1 := D.Words[D.Check(Int64(1564675)+0)];
    v2 := v1 or (128);
    D.Words[D.Check(Int64(1564675)+0)] := v2;
    begin D.Step(224); goto B224 end;
  B224:
    D.Words[D.Global(5)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B227, B296, B366, B404, B416, B442;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      227: goto B227;
      296: goto B296;
      366: goto B366;
      404: goto B404;
      416: goto B416;
      442: goto B442;
    else D.Trap('invalid continuation') end;
  B227:
    D.Reserve(5);
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 73;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+7)] := 16;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+9)] := 1;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+8)] := 1;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+10)] := 1;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+11)] := 4;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+4)] := 4;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+2)] := 480;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+3)] := 360;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+1)] := 1145913892;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v13)+14)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v15)+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v17)+13)] := 15;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+13)];
    D.Words[D.Check(D.Frame^+7)] := v19;
    v20 := Ord(v19 >= 0);
    if v20=0 then begin D.Step(366); goto B366 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Global(12)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Pool()+2;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := v12 and (15);
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    v15 := SarLongInt(v14,2 and 31);
    D.Words[D.Check(Int64(v10)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := SarLongInt(v16,4 and 31);
    D.Words[D.Check(D.Frame^+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Pool()+2;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := v20 and (15);
    if (v21<0) or (v21>15) then D.Trap('range');
    v22 := D.Words[D.Check(Int64(v19)+(v21))];
    v23 := SarLongInt(v22,2 and 31);
    D.Words[D.Check(Int64(v18)+1)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := SarLongInt(v24,4 and 31);
    D.Words[D.Check(D.Frame^+5)] := v25;
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Pool()+2;
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := v28 and (15);
    if (v29<0) or (v29>15) then D.Trap('range');
    v30 := D.Words[D.Check(Int64(v27)+(v29))];
    v31 := SarLongInt(v30,2 and 31);
    D.Words[D.Check(Int64(v26)+2)] := v31;
    v32 := D.Words[D.Check(D.Frame^+4)];
    v33 := LongInt(Int64(v32) + (1));
    D.Words[D.Check(D.Frame^+4)] := v33;
    v34 := D.Words[D.Check(D.Frame^+7)];
    v35 := Ord(v33 > v34);
    if v35=0 then begin D.Step(296); goto B296 end else begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 512;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := 512;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+2)] := 16;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+3)] := 2064384;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+5)] := 15;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (6));
    D.ResultWord(v9);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    PC := 404;
    D.Invoke(D.Target(7),6);
    Exit;
  B404:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(442); goto B442 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) * (v10));
    v12 := LongInt(Int64(v6) * (v11));
    v13 := LongInt(Int64(v5) + (v12));
    D.Words[D.Check(Int64(v2)+(v3))] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(416); goto B416 end else begin D.Step(442); goto B442 end;
  B442:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B443, B459, B469, B473, B475, B480, B498, B563, B585, B594, B597, B603;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      443: goto B443;
      459: goto B459;
      469: goto B469;
      473: goto B473;
      475: goto B475;
      480: goto B480;
      498: goto B498;
      563: goto B563;
      585: goto B585;
      594: goto B594;
      597: goto B597;
      603: goto B603;
    else D.Trap('invalid continuation') end;
  B443:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(473); goto B473 end end else begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 > 16);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(473); goto B473 end end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Argument();
    if v1=0 then begin D.Step(480); goto B480 end else begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B480:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := Ord(v2 <= v8);
    if v9=0 then begin D.Step(594); goto B594 end else begin D.Step(498); goto B498 end;
  B498:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and (3);
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := v8 and (3);
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := v12 and (3);
    v14 := LongInt(Cardinal(v13) shl (2 and 31));
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Pool()+2;
    v16 := D.Words[D.Check(D.Frame^+8)];
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v15)+(v16))];
    v18 := D.Pool()+2;
    v19 := D.Words[D.Check(D.Frame^+9)];
    if (v19<0) or (v19>15) then D.Trap('range');
    v20 := D.Words[D.Check(Int64(v18)+(v19))];
    v21 := LongInt(RolDWord(Cardinal(v20),4 and 31));
    v22 := LongInt(Int64(v17) + (v21));
    v23 := D.Pool()+2;
    v24 := D.Words[D.Check(D.Frame^+10)];
    if (v24<0) or (v24>15) then D.Trap('range');
    v25 := D.Words[D.Check(Int64(v23)+(v24))];
    v26 := LongInt(RolDWord(Cardinal(v25),8 and 31));
    v27 := LongInt(Int64(v22) + (v26));
    D.Words[D.Check(D.Frame^+6)] := v27;
    v28 := D.Words[D.Global(12)];
    v29 := D.Words[D.Check(D.Frame^+5)];
    if (v29<0) or (v29>15) then D.Trap('range');
    v30 := D.Words[D.Check(Int64(v28)+(v29))];
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := Ord(v30 <> v31);
    if v32=0 then begin D.Step(585); goto B585 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*3);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*3);
    D.ForwardWords(v6,v9,3);
    begin D.Step(585); goto B585 end;
  B585:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(498); goto B498 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(603); goto B603 end else begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 603;
    D.Enter(1,D.Frame^);
    Exit;
  B603:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B604, B620, B630, B634, B636, B641, B657, B726;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      604: goto B604;
      620: goto B620;
      630: goto B630;
      634: goto B634;
      636: goto B636;
      641: goto B641;
      657: goto B657;
      726: goto B726;
    else D.Trap('invalid continuation') end;
  B604:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(634); goto B634 end end else begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 > 16);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(634); goto B634 end end else begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Argument();
    if v1=0 then begin D.Step(641); goto B641 end else begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B641:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := Ord(v2 <= v8);
    if v9=0 then begin D.Step(726); goto B726 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Pool()+2;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := v9 and (15);
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    v12 := SarLongInt(v11,2 and 31);
    D.Words[D.Check(Int64(v7)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := SarLongInt(v13,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Pool()+2;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := v17 and (15);
    if (v18<0) or (v18>15) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v16)+(v18))];
    v20 := SarLongInt(v19,2 and 31);
    D.Words[D.Check(Int64(v15)+1)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := SarLongInt(v21,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v22;
    v23 := D.Words[D.Check(D.Frame^+10)];
    v24 := D.Pool()+2;
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := v25 and (15);
    if (v26<0) or (v26>15) then D.Trap('range');
    v27 := D.Words[D.Check(Int64(v24)+(v26))];
    v28 := SarLongInt(v27,2 and 31);
    D.Words[D.Check(Int64(v23)+2)] := v28;
    v29 := D.Words[D.Check(D.Frame^+6)];
    v30 := LongInt(Int64(v29) + (1));
    D.Words[D.Check(D.Frame^+6)] := v30;
    v31 := D.Words[D.Check(D.Frame^+9)];
    v32 := Ord(v30 > v31);
    if v32=0 then begin D.Step(657); goto B657 end else begin D.Step(726); goto B726 end;
  B726:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B727, B734, B740, B742, B747, B761;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      727: goto B727;
      734: goto B734;
      740: goto B740;
      742: goto B742;
      747: goto B747;
      761: goto B761;
    else D.Trap('invalid continuation') end;
  B727:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(740); goto B740 end end else begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 511);
    D.ResultWord(v3);
    begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Argument();
    if v1=0 then begin D.Step(747); goto B747 end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B747:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := SarLongInt(v4,4 and 31);
    v6 := LongInt(Cardinal(v5) shl (4 and 31));
    D.Words[D.Check(Int64(v1)+5)] := v6;
    v7 := D.Words[D.Global(12)];
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 761;
    D.Enter(1,D.Frame^);
    Exit;
  B761:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B762, B769, B775, B777, B782, B796;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      762: goto B762;
      769: goto B769;
      775: goto B775;
      777: goto B777;
      782: goto B782;
      796: goto B796;
    else D.Trap('invalid continuation') end;
  B762:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(775); goto B775 end end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 511);
    D.ResultWord(v3);
    begin D.Step(775); goto B775 end;
  B775:
    v1 := D.Argument();
    if v1=0 then begin D.Step(782); goto B782 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 132;
    D.ReturnFrame();
    Exit;
  B782:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := SarLongInt(v4,4 and 31);
    v6 := LongInt(Cardinal(v5) shl (4 and 31));
    D.Words[D.Check(Int64(v1)+6)] := v6;
    v7 := D.Words[D.Global(12)];
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 796;
    D.Enter(1,D.Frame^);
    Exit;
  B796:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B797, B817, B824, B830, B838, B842, B863, B874, B884, B886, B888, B892, B901, B903, B905, B908, B909, B921;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      797: goto B797;
      817: goto B817;
      824: goto B824;
      830: goto B830;
      838: goto B838;
      842: goto B842;
      863: goto B863;
      874: goto B874;
      884: goto B884;
      886: goto B886;
      888: goto B888;
      892: goto B892;
      901: goto B901;
      903: goto B903;
      905: goto B905;
      908: goto B908;
      909: goto B909;
      921: goto B921;
    else D.Trap('invalid continuation') end;
  B797:
    D.Reserve(3);
    D.Words[D.Global(10)] := 2031632;
    D.Words[D.Global(9)] := 2031616;
    D.Words[D.Global(8)] := 2031648;
    begin D.Step(817); goto B817 end;
  B817:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(817); goto B817 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(824); goto B824 end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(4095);
    PC := 838;
    D.Invoke(D.Target(7),6);
    Exit;
  B838:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(842); goto B842 end;
  B842:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Pool()+18;
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v1)+(v2))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(842); goto B842 end else begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+0)] := 347602944;
    D.Words[D.Check(D.Frame^+4)] := 40000;
    begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(886); goto B886 end end else begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Argument();
    if v1=0 then begin D.Step(874); goto B874 end else begin D.Step(888); goto B888 end;
  B888:
    D.Words[D.Check(D.Frame^+5)] := 40000;
    begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (1);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(903); goto B903 end end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Argument();
    if v1=0 then begin D.Step(892); goto B892 end else begin D.Step(905); goto B905 end;
  B905:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(909); goto B909 end end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    begin D.Step(909); goto B909 end;
  B909:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Global(13)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 921;
    D.Enter(1,D.Frame^);
    Exit;
  B921:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B922, B937, B938, B940, B955, B958, B960, B961, B963, B964, B975, B978, B982, B983, B985, B986, B988, B989, B991, B992, B994, B995, B1001, B1002, B1006;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      922: goto B922;
      937: goto B937;
      938: goto B938;
      940: goto B940;
      955: goto B955;
      958: goto B958;
      960: goto B960;
      961: goto B961;
      963: goto B963;
      964: goto B964;
      975: goto B975;
      978: goto B978;
      982: goto B982;
      983: goto B983;
      985: goto B985;
      986: goto B986;
      988: goto B988;
      989: goto B989;
      991: goto B991;
      992: goto B992;
      994: goto B994;
      995: goto B995;
      1001: goto B1001;
      1002: goto B1002;
      1006: goto B1006;
    else D.Trap('invalid continuation') end;
  B922:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+34;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+42;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(940); goto B940 end else begin D.Step(937); goto B937 end;
  B937:
    PC := 938;
    D.Enter(9,D.Frame^);
    Exit;
  B938:
    D.Words[D.Global(6)] := 1;
    begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := v3 and (255);
    v5 := Ord((v4>=0) and (v4<=7));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1001); goto B1001 end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B958:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 960;
    D.Enter(2,D.Frame^);
    Exit;
  B960:
    D.ReturnFrame();
    Exit;
  B961:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 963;
    D.Enter(3,D.Frame^);
    Exit;
  B963:
    D.ReturnFrame();
    Exit;
  B964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,8 and 31);
    v4 := LongInt(Int64(v3) - (2));
    v5 := Ord((v4>=0) and (v4<=4));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(995); goto B995 end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    PC := 982;
    D.Enter(4,D.Frame^);
    Exit;
  B982:
    D.ReturnFrame();
    Exit;
  B983:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 985;
    D.Enter(6,D.Frame^);
    Exit;
  B985:
    D.ReturnFrame();
    Exit;
  B986:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 988;
    D.Enter(5,D.Frame^);
    Exit;
  B988:
    D.ReturnFrame();
    Exit;
  B989:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 991;
    D.Enter(7,D.Frame^);
    Exit;
  B991:
    D.ReturnFrame();
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 994;
    D.Enter(8,D.Frame^);
    Exit;
  B994:
    D.ReturnFrame();
    Exit;
  B995:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B1001:
    v1 := D.Argument();
    begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(1006); goto B1006 end;
  B1006:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1007, B1029, B1034, B1041, B1069, B1075, B1079, B1093, B1096, B1099, B1104;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1007: goto B1007;
      1029: goto B1029;
      1034: goto B1034;
      1041: goto B1041;
      1069: goto B1069;
      1075: goto B1075;
      1079: goto B1079;
      1093: goto B1093;
      1096: goto B1096;
      1099: goto B1099;
      1104: goto B1104;
    else D.Trap('invalid continuation') end;
  B1007:
    D.Words[D.Global(8)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(17)] := v1;
    v2 := D.ExternalWord(D.Target(9),1);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Global(16);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 1029;
    D.Invoke(D.Target(9),1);
    Exit;
  B1029:
    v1 := D.ExternalWord(D.Target(9),3);
    if v1=0 then begin D.ResultWord(0); begin D.Step(1041); goto B1041 end end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Pool()+47;
    v2 := D.Words[D.Global(16)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(1041); goto B1041 end;
  B1041:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 0;
    v2 := D.Reserve(2);
    v3 := D.Pool()+49;
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 4;
    v4 := D.Pool()+51;
    v5 := D.Token(0,10);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 1069;
    D.Invoke(D.Target(5),33);
    Exit;
  B1069:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    if v1=0 then begin D.Step(1079); goto B1079 end else begin D.Step(1075); goto B1075 end;
  B1075:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1079:
    v1 := D.ExternalWord(D.Target(9),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Pool()+52;
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 1093;
    D.Invoke(D.Target(9),4);
    Exit;
  B1093:
    PC := 1096;
    D.Invoke(D.Target(9),8);
    Exit;
  B1096:
    PC := 1099;
    D.Invoke(D.Target(3),1);
    Exit;
  B1099:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1104;
    D.Invoke(D.Target(3),9);
    Exit;
  B1104:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..120: Routine1;
    127..177: Routine2;
    178..224: Routine3;
    227..442: Routine4;
    443..603: Routine5;
    604..726: Routine6;
    727..761: Routine7;
    762..796: Routine8;
    797..921: Routine9;
    922..1006: Routine10;
    1007..1104: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
