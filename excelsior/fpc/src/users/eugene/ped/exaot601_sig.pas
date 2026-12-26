unit ExAot601_sig;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/sig.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init601(var Image: TCodeModule);
procedure Run601(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init601(var Image: TCodeModule);
  const DataBytes: array[0..671] of Byte = (
    115,105,103,0,102,105,120,101,100,0,0,0,102,97,110,116,111,109,0,0,112,111,119,101,114,0,0,0,98,121,101,0,
    110,97,109,101,0,0,0,0,107,105,108,108,0,0,0,0,110,101,120,116,0,0,0,0,108,105,115,116,0,0,0,0,
    243,201,199,206,193,204,32,37,115,46,0,0,32,225,212,210,201,194,213,212,217,32,58,0,32,102,105,120,101,100,0,0,
    32,102,97,110,116,111,109,0,32,112,111,119,101,114,0,0,92,110,0,0,62,0,0,0,92,110,0,0,78,101,119,32,
    110,97,109,101,58,0,0,0,92,110,0,0,67,97,110,32,110,111,116,32,107,105,108,108,32,115,105,103,110,97,108,32,
    34,46,46,102,114,101,101,46,46,34,92,110,0,0,0,0,75,105,108,108,32,115,105,103,110,97,108,32,37,115,63,32,
    0,0,0,0,121,101,115,92,110,0,0,0,110,111,92,110,0,0,0,0,45,45,45,45,45,45,45,45,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,92,110,0,0,37,45,49,53,115,32,0,0,92,110,0,0,92,110,0,0,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,92,110,0,0,238,197,208,207,
    206,209,212,206,193,209,32,203,207,205,193,206,196,193,46,92,110,0,0,0,111,1,0,0,131,1,0,0,151,1,0,0,
    171,1,0,0,172,1,0,0,195,1,0,0,125,2,0,0,152,2,0,0,83,105,103,110,97,108,32,58,32,37,115,92,
    110,0,0,0,83,105,103,110,97,108,32,37,115,32,99,70,114,101,101,61,37,100,32,73,100,101,110,116,61,37,100,32,
    120,48,61,37,100,32,121,48,61,37,100,32,120,49,61,37,100,32,121,49,61,37,100,32,108,97,121,101,114,61,37,123,
    125,92,110,0,37,115,0,0,71,78,68,0,46,46,102,114,101,101,46,46,0,0,0,0,87,97,114,110,105,110,103,58,
    32,99,97,110,32,110,111,116,32,102,105,110,100,32,115,105,103,110,97,108,32,34,46,46,102,114,101,101,46,46,34,92,
    110,0,0,0,233,205,209,32,211,201,199,206,193,204,193,58,32,0,0,0,92,110,0,0,238,197,212,32,211,201,199,206,
    193,204,193,32,37,115,92,110,0,0,0,0,19,4,0,0,36,0,0,0,142,0,0,0,176,0,0,0,5,3,0,0,
    27,3,0,0,60,3,0,0,168,3,0,0,197,3,0,0,10,0,0,0,136,19,0,0,9,0,0,0,32,0,0,0,
    6,0,0,0,4,0,0,0,5,0,0,0,20,0,0,0,3,0,0,0,20,0,0,0,2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'sig'; Path := Name+'.pas';
    Pool := 147; Procs := 9; Code := Procs;
    Multi := 6; Extra := 5087;
    Globals := 27; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 849;
    Imports[2].Target := 859;
    Imports[3].Target := 846;
    Imports[4].Target := 848;
    Imports[5].Target := 0;
    Imports[6].Target := 390;
    Imports[7].Target := 388;
    Imports[8].Target := 389;
    Imports[9].Target := 387;
    Imports[10].Target := 858;
    Imports[11].Target := 845;
    Imports[12].Target := 847;
  end end;

procedure Run601(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B36, B51, B53, B58, B62, B67, B75, B80, B83, B87, B95, B100, B103, B107, B110, B114, B126, B131, B140;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      36: goto B36;
      51: goto B51;
      53: goto B53;
      58: goto B58;
      62: goto B62;
      67: goto B67;
      75: goto B75;
      80: goto B80;
      83: goto B83;
      87: goto B87;
      95: goto B95;
      100: goto B100;
      103: goto B103;
      107: goto B107;
      110: goto B110;
      114: goto B114;
      126: goto B126;
      131: goto B131;
      140: goto B140;
    else D.Trap('invalid continuation') end;
  B36:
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
    v7 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v7;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 7;
    begin D.Step(51); goto B51 end;
  B51:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(53); goto B53 end;
  B53:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    begin D.Step(58); goto B58 end;
  B58:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (v1 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(15);
    begin D.Step(62); goto B62 end;
  B62:
    v1 := D.Argument();
    v2 := D.Argument();
    if (v2<0) or (v2>v1) then D.Trap('range');
    v3 := D.Argument();
    v4 := D.Bytes[D.ByteIndex(v3,v2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(87); goto B87 end else begin D.Step(67); goto B67 end;
  B67:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(131); goto B131 end else begin D.Step(75); goto B75 end;
  B75:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(83); goto B83 end else begin D.Step(80); goto B80 end;
  B80:
    v1 := -(2);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B83:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(131); goto B131 end;
  B87:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(107); goto B107 end else begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(103); goto B103 end else begin D.Step(100); goto B100 end;
  B100:
    v1 := -(2);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(131); goto B131 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Argument();
    v2 := D.Argument();
    if (v2<0) or (v2>v1) then D.Trap('range');
    v3 := D.Argument();
    v4 := D.Bytes[D.ByteIndex(v3,v2)];
    v5 := D.Words[D.Global(9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := D.Argument();
    v8 := Ord(v7 = v6);
    if v8=0 then begin D.Step(131); goto B131 end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(53); goto B53 end;
  B131:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(51); goto B51 end else begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B142, B153, B154, B160, B168, B175;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      142: goto B142;
      153: goto B153;
      154: goto B154;
      160: goto B160;
      168: goto B168;
      175: goto B175;
    else D.Trap('invalid continuation') end;
  B142:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 1);
    if v5=0 then begin D.Step(154); goto B154 end else begin D.Step(153); goto B153 end;
  B153:
    D.ReturnFrame();
    Exit;
  B154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(175); goto B175 end else begin D.Step(160); goto B160 end;
  B160:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(175); goto B175 end else begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 175;
    D.Invoke(D.Target(4),3);
    Exit;
  B175:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B176, B248, B262, B274, B280, B290, B296, B306, B312, B322, B332, B342, B352, B356, B364, B367, B373, B380, B387, B393, B400, B407, B413, B420, B427, B428, B439, B449, B451, B456, B467, B469, B484, B489, B496, B500, B502, B512, B519, B529, B539, B545, B551, B556, B563, B564, B575, B600, B605, B607, B624, B634, B637, B645, B647, B664, B675, B686, B706, B715, B725, B734, B744, B755, B758, B770;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      176: goto B176;
      248: goto B248;
      262: goto B262;
      274: goto B274;
      280: goto B280;
      290: goto B290;
      296: goto B296;
      306: goto B306;
      312: goto B312;
      322: goto B322;
      332: goto B332;
      342: goto B342;
      352: goto B352;
      356: goto B356;
      364: goto B364;
      367: goto B367;
      373: goto B373;
      380: goto B380;
      387: goto B387;
      393: goto B393;
      400: goto B400;
      407: goto B407;
      413: goto B413;
      420: goto B420;
      427: goto B427;
      428: goto B428;
      439: goto B439;
      449: goto B449;
      451: goto B451;
      456: goto B456;
      467: goto B467;
      469: goto B469;
      484: goto B484;
      489: goto B489;
      496: goto B496;
      500: goto B500;
      502: goto B502;
      512: goto B512;
      519: goto B519;
      529: goto B529;
      539: goto B539;
      545: goto B545;
      551: goto B551;
      556: goto B556;
      563: goto B563;
      564: goto B564;
      575: goto B575;
      600: goto B600;
      605: goto B605;
      607: goto B607;
      624: goto B624;
      634: goto B634;
      637: goto B637;
      645: goto B645;
      647: goto B647;
      664: goto B664;
      675: goto B675;
      686: goto B686;
      706: goto B706;
      715: goto B715;
      725: goto B725;
      734: goto B734;
      744: goto B744;
      755: goto B755;
      758: goto B758;
      770: goto B770;
    else D.Trap('invalid continuation') end;
  B176:
    D.Reserve(5);
    v1 := D.Pool()+93;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := D.Pool()+1;
    D.ForwardWords(v3,v4,2);
    v5 := D.Words[D.Global(9)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.Pool()+3;
    D.ForwardWords(v6,v7,2);
    v8 := D.Words[D.Global(9)];
    v9 := LongInt(Int64(v8) + (8));
    v10 := D.Pool()+5;
    D.ForwardWords(v9,v10,2);
    v11 := D.Words[D.Global(9)];
    v12 := LongInt(Int64(v11) + (12));
    v13 := D.Pool()+7;
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v12)+0)] := v14;
    v15 := D.Words[D.Global(9)];
    v16 := D.Check(Int64(v15)+16);
    v17 := D.Pool()+8;
    D.ForwardWords(v16,v17,2);
    v18 := D.Words[D.Global(9)];
    v19 := D.Check(Int64(v18)+20);
    v20 := D.Pool()+10;
    D.ForwardWords(v19,v20,2);
    v21 := D.Words[D.Global(9)];
    v22 := D.Check(Int64(v21)+24);
    v23 := D.Pool()+12;
    D.ForwardWords(v22,v23,2);
    v24 := D.Words[D.Global(9)];
    v25 := D.Check(Int64(v24)+28);
    v26 := D.Pool()+14;
    D.ForwardWords(v25,v26,2);
    begin D.Step(248); goto B248 end;
  B248:
    v1 := D.Pool()+16;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 262;
    D.Invoke(D.Target(1),1);
    Exit;
  B262:
    D.Release(1);
    v1 := D.Pool()+19;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 274;
    D.Invoke(D.Target(1),1);
    Exit;
  B274:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(290); goto B290 end else begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Pool()+22;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 290;
    D.Invoke(D.Target(1),1);
    Exit;
  B290:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(306); goto B306 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Pool()+24;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 306;
    D.Invoke(D.Target(1),1);
    Exit;
  B306:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(322); goto B322 end else begin D.Step(312); goto B312 end;
  B312:
    v1 := D.Pool()+26;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 322;
    D.Invoke(D.Target(1),1);
    Exit;
  B322:
    v1 := D.Pool()+28;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 332;
    D.Invoke(D.Target(1),1);
    Exit;
  B332:
    v1 := D.Pool()+29;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 342;
    D.Invoke(D.Target(9),1);
    Exit;
  B342:
    v1 := D.Pool()+30;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 352;
    D.Invoke(D.Target(1),1);
    Exit;
  B352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 356;
    D.Enter(1,D.Frame^);
    Exit;
  B356:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(758); goto B758 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B367:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(380); goto B380 end else begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 2);
    begin D.Step(248); goto B248 end;
  B380:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    begin D.Step(248); goto B248 end;
  B387:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(400); goto B400 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 1);
    begin D.Step(248); goto B248 end;
  B400:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 1);
    begin D.Step(248); goto B248 end;
  B407:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(420); goto B420 end else begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 0);
    begin D.Step(248); goto B248 end;
  B420:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(248); goto B248 end;
  B427:
    D.ReturnFrame();
    Exit;
  B428:
    v1 := D.Pool()+31;
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 439;
    D.Invoke(D.Target(9),1);
    Exit;
  B439:
    v1 := D.Pool()+34;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 449;
    D.Invoke(D.Target(1),1);
    Exit;
  B449:
    begin D.Step(248); goto B248 end;
  B451:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(469); goto B469 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Pool()+35;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 467;
    D.Invoke(D.Target(1),1);
    Exit;
  B467:
    begin D.Step(248); goto B248 end;
  B469:
    v1 := D.Pool()+44;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 484;
    D.Invoke(D.Target(1),1);
    Exit;
  B484:
    D.Release(1);
    PC := 489;
    D.Invoke(D.Target(1),11);
    Exit;
  B489:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 121);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(500); goto B500 end end else begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 89);
    D.ResultWord(v2);
    begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Argument();
    if v1=0 then begin D.Step(624); goto B624 end else begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Pool()+49;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 512;
    D.Invoke(D.Target(1),1);
    Exit;
  B512:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 519;
    D.Invoke(D.Target(4),4);
    Exit;
  B519:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 529;
    D.Invoke(D.Target(4),5);
    Exit;
  B529:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 539;
    D.Invoke(D.Target(4),5);
    Exit;
  B539:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 545;
    D.Invoke(D.Target(4),11);
    Exit;
  B545:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 551;
    D.Invoke(D.Target(4),2);
    Exit;
  B551:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 556;
    D.Invoke(D.Target(4),11);
    Exit;
  B556:
    v1 := D.Global(11);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(564); goto B564 end else begin D.Step(563); goto B563 end;
  B563:
    D.ReturnFrame();
    Exit;
  B564:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(600); goto B600 end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>4999) then D.Trap('range');
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>4999) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(575); goto B575 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(607); goto B607 end else begin D.Step(605); goto B605 end;
  B605:
    D.Words[D.Global(12)] := 0;
    begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>4999) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(7)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v5) + (11));
    D.ForwardWords(v4,v6,4);
    begin D.Step(248); goto B248 end;
  B624:
    v1 := D.Pool()+51;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 634;
    D.Invoke(D.Target(1),1);
    Exit;
  B634:
    begin D.Step(248); goto B248 end;
  B637:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(647); goto B647 end else begin D.Step(645); goto B645 end;
  B645:
    D.Words[D.Global(12)] := 0;
    begin D.Step(647); goto B647 end;
  B647:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>4999) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(7)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v5) + (11));
    D.ForwardWords(v4,v6,4);
    begin D.Step(248); goto B248 end;
  B664:
    v1 := D.Pool()+53;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(58);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 675;
    D.Invoke(D.Target(1),1);
    Exit;
  B675:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(734); goto B734 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Pool()+68;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>4999) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v5) + (11));
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 706;
    D.Invoke(D.Target(1),1);
    Exit;
  B706:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (3);
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(725); goto B725 end else begin D.Step(715); goto B715 end;
  B715:
    v1 := D.Pool()+70;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 725;
    D.Invoke(D.Target(1),1);
    Exit;
  B725:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(686); goto B686 end else begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Pool()+71;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 744;
    D.Invoke(D.Target(1),1);
    Exit;
  B744:
    v1 := D.Pool()+72;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(58);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 755;
    D.Invoke(D.Target(1),1);
    Exit;
  B755:
    begin D.Step(248); goto B248 end;
  B758:
    v1 := D.Argument();
    v2 := D.Pool()+87;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 770;
    D.Invoke(D.Target(1),1);
    Exit;
  B770:
    begin D.Step(248); goto B248 end;
  end;
  procedure Routine4;
  label B773, B782, B783, B791, B792;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      773: goto B773;
      782: goto B782;
      783: goto B783;
      791: goto B791;
      792: goto B792;
    else D.Trap('invalid continuation') end;
  B773:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(783); goto B783 end else begin D.Step(782); goto B782 end;
  B782:
    D.ReturnFrame();
    Exit;
  B783:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(6)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(792); goto B792 end else begin D.Step(791); goto B791 end;
  B791:
    D.ReturnFrame();
    Exit;
  B792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B795, B804, B805, B814, B816, B827;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      795: goto B795;
      804: goto B804;
      805: goto B805;
      814: goto B814;
      816: goto B816;
      827: goto B827;
    else D.Trap('invalid continuation') end;
  B795:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(805); goto B805 end else begin D.Step(804); goto B804 end;
  B804:
    D.ReturnFrame();
    Exit;
  B805:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (11));
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 814;
    D.Invoke(D.Target(3),1);
    Exit;
  B814:
    v1 := D.Argument();
    if v1=0 then begin D.Step(827); goto B827 end else begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>4999) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(11);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(827); goto B827 end;
  B827:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B828, B844, B846, B848, B855, B879, B918, B921, B926, B931, B935;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      828: goto B828;
      844: goto B844;
      846: goto B846;
      848: goto B848;
      855: goto B855;
      879: goto B879;
      918: goto B918;
      921: goto B921;
      926: goto B926;
      931: goto B931;
      935: goto B935;
    else D.Trap('invalid continuation') end;
  B828:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Global(11)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 844;
    D.Invoke(D.Target(4),5);
    Exit;
  B844:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(846); goto B846 end;
  B846:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(11)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(931); goto B931 end else begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>4999) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := LongInt(Int64(v3) + (11));
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>4999) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := LongInt(Int64(v8) + (11));
    D.CompareText(v4,v9,v10,v11);
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(926); goto B926 end else begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>4999) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>4999) then D.Trap('range');
    v6 := D.Words[D.Global(10)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    if (v8<0) or (v8>4999) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    D.Words[D.Check(Int64(v4)+(v5))] := v9;
    v10 := D.Words[D.Global(10)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (1));
    if (v12<0) or (v12>4999) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+(v12))] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := Ord(v14 > 1);
    if v15=0 then begin D.Step(921); goto B921 end else begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(848); goto B848 end;
  B926:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(848); goto B848 end;
  B931:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(846); goto B846 end else begin D.Step(935); goto B935 end;
  B935:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B936, B945, B946, B960;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      936: goto B936;
      945: goto B945;
      946: goto B946;
      960: goto B960;
    else D.Trap('invalid continuation') end;
  B936:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(946); goto B946 end else begin D.Step(945); goto B945 end;
  B945:
    D.ReturnFrame();
    Exit;
  B946:
    v1 := D.Pool()+101;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 960;
    D.Invoke(D.Target(12),12);
    Exit;
  B960:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(7)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B965, B974, B975, B980, B986, B992, B1035, B1037, B1040, B1042;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      965: goto B965;
      974: goto B974;
      975: goto B975;
      980: goto B980;
      986: goto B986;
      992: goto B992;
      1035: goto B1035;
      1037: goto B1037;
      1040: goto B1040;
      1042: goto B1042;
    else D.Trap('invalid continuation') end;
  B965:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(975); goto B975 end else begin D.Step(974); goto B974 end;
  B974:
    D.ReturnFrame();
    Exit;
  B975:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 980;
    D.Invoke(D.Target(5),1);
    Exit;
  B980:
    v1 := D.ExternalWord(D.Target(5),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1042); goto B1042 end else begin D.Step(986); goto B986 end;
  B986:
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1037); goto B1037 end else begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Pool()+105;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (11));
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Store(v7);
    v8 := D.ExternalWord(D.Target(5),11);
    D.Store(v8);
    v9 := D.ExternalWord(D.Target(5),2);
    D.Store(v9);
    v10 := D.ExternalWord(D.Target(5),4);
    D.Store(v10);
    v11 := D.ExternalWord(D.Target(5),3);
    D.Store(v11);
    v12 := D.ExternalWord(D.Target(5),5);
    D.Store(v12);
    v13 := D.ExternalWord(D.Target(5),8);
    D.Store(v13);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 1035;
    D.Invoke(D.Target(12),12);
    Exit;
  B1035:
    D.Release(8);
    begin D.Step(1037); goto B1037 end;
  B1037:
    PC := 1040;
    D.Invoke(D.Target(5),2);
    Exit;
  B1040:
    begin D.Step(980); goto B980 end;
  B1042:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1043, B1052, B1058, B1064, B1067, B1071, B1073, B1087, B1092, B1098, B1116, B1123, B1125, B1135, B1138, B1143, B1145, B1155, B1158, B1176, B1183, B1194, B1203, B1213, B1220, B1221, B1226, B1243, B1245, B1258, B1262, B1266;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1043: goto B1043;
      1052: goto B1052;
      1058: goto B1058;
      1064: goto B1064;
      1067: goto B1067;
      1071: goto B1071;
      1073: goto B1073;
      1087: goto B1087;
      1092: goto B1092;
      1098: goto B1098;
      1116: goto B1116;
      1123: goto B1123;
      1125: goto B1125;
      1135: goto B1135;
      1138: goto B1138;
      1143: goto B1143;
      1145: goto B1145;
      1155: goto B1155;
      1158: goto B1158;
      1176: goto B1176;
      1183: goto B1183;
      1194: goto B1194;
      1203: goto B1203;
      1213: goto B1213;
      1220: goto B1220;
      1221: goto B1221;
      1226: goto B1226;
      1243: goto B1243;
      1245: goto B1245;
      1258: goto B1258;
      1262: goto B1262;
      1266: goto B1266;
    else D.Trap('invalid continuation') end;
  B1043:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    PC := 1052;
    D.Invoke(D.Target(2),3);
    Exit;
  B1052:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1058;
    D.Invoke(D.Target(2),1);
    Exit;
  B1058:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1067); goto B1067 end else begin D.Step(1064); goto B1064 end;
  B1064:
    D.Finished^ := True;
    Exit;
  B1067:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1071;
    D.Invoke(D.Target(7),1);
    Exit;
  B1071:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Pool()+121;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(7),2);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1087;
    D.Invoke(D.Target(1),1);
    Exit;
  B1087:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B1092:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1098;
    D.Invoke(D.Target(6),1);
    Exit;
  B1098:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+122;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 1116;
    D.Invoke(D.Target(10),1);
    Exit;
  B1116:
    D.Release(2);
    D.ResultWord(108);
    PC := 1123;
    D.Invoke(D.Target(2),4);
    Exit;
  B1123:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1138); goto B1138 end else begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1135;
    D.Invoke(D.Target(4),5);
    Exit;
  B1135:
    D.Finished^ := True;
    Exit;
  B1138:
    D.ResultWord(98);
    PC := 1143;
    D.Invoke(D.Target(2),4);
    Exit;
  B1143:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1155;
    D.Invoke(D.Target(4),5);
    Exit;
  B1155:
    D.Finished^ := True;
    Exit;
  B1158:
    D.Words[D.Global(7)] := 2147483520;
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+123;
    D.ForwardWords(v1,v2,3);
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Token(0,4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1176;
    D.Invoke(D.Target(4),5);
    Exit;
  B1176:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(8)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Pool()+126;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(41);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1194;
    D.Invoke(D.Target(1),1);
    Exit;
  B1194:
    v1 := D.Pool()+137;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 1203;
    D.Invoke(D.Target(9),1);
    Exit;
  B1203:
    v1 := D.Pool()+141;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1213;
    D.Invoke(D.Target(1),1);
    Exit;
  B1213:
    v1 := D.Words[D.Global(6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1262); goto B1262 end else begin D.Step(1220); goto B1220 end;
  B1220:
    PC := 1221;
    D.Enter(6,D.Frame^);
    Exit;
  B1221:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1226); goto B1226 end;
  B1226:
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(12)];
    if (v2<0) or (v2>4999) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(7)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v5) + (11));
    D.ForwardWords(v4,v6,4);
    PC := 1243;
    D.Enter(3,D.Frame^);
    Exit;
  B1243:
    begin D.Step(1194); goto B1194 end;
  B1245:
    v1 := D.Pool()+142;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1258;
    D.Invoke(D.Target(1),1);
    Exit;
  B1258:
    D.Release(1);
    begin D.Step(1194); goto B1194 end;
  B1262:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1266;
    D.Invoke(D.Target(6),3);
    Exit;
  B1266:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    36..140: Routine1;
    142..175: Routine2;
    176..770: Routine3;
    773..792: Routine4;
    795..827: Routine5;
    828..935: Routine6;
    936..960: Routine7;
    965..1042: Routine8;
    1043..1266: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
