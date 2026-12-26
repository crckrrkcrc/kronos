unit ExAot539_pedFlex;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedFlex.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init539(var Image: TCodeModule);
procedure Run539(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init539(var Image: TCodeModule);
  const DataBytes: array[0..43] of Byte = (
    112,101,100,70,108,101,120,0,46,46,102,114,101,101,46,46,0,0,0,0,218,3,0,0,102,3,0,0,24,0,0,0,
    229,0,0,0,125,1,0,0,199,2,0,0);

  begin with Image do begin
    Name := 'pedFlex'; Path := Name+'.pas';
    Pool := 5; Procs := 6; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 19; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 537;
    Imports[1].Target := 530;
    Imports[2].Target := 532;
    Imports[3].Target := 55;
    Imports[4].Target := 544;
    Imports[5].Target := 541;
  end end;

procedure Run539(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B24, B39, B40, B42, B49, B53, B58, B65, B67, B72, B77, B86, B105, B131, B138, B146, B149, B155, B158, B197, B200, B210, B215;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      24: goto B24;
      39: goto B39;
      40: goto B40;
      42: goto B42;
      49: goto B49;
      53: goto B53;
      58: goto B58;
      65: goto B65;
      67: goto B67;
      72: goto B72;
      77: goto B77;
      86: goto B86;
      105: goto B105;
      131: goto B131;
      138: goto B138;
      146: goto B146;
      149: goto B149;
      155: goto B155;
      158: goto B158;
      197: goto B197;
      200: goto B200;
      210: goto B210;
      215: goto B215;
    else D.Trap('invalid continuation') end;
  B24:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 4);
    if v5=0 then begin D.Step(40); goto B40 end else begin D.Step(39); goto B39 end;
  B39:
    D.ReturnFrame();
    Exit;
  B40:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(42); goto B42 end;
  B42:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 49;
    D.Invoke(D.Target(5),7);
    Exit;
  B49:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(58); goto B58 end else begin D.Step(53); goto B53 end;
  B53:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(42); goto B42 end;
  B58:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 65;
    D.Invoke(D.Target(1),7);
    Exit;
  B65:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(67); goto B67 end;
  B67:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 15);
    if v2=0 then begin D.Step(105); goto B105 end else begin D.Step(72); goto B72 end;
  B72:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(105); goto B105 end else begin D.Step(77); goto B77 end;
  B77:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(105); goto B105 end else begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (11));
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(67); goto B67 end;
  B105:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(Int64(v7)+2)] := v9;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+10)];
    D.Words[D.Check(D.Frame^+10)] := v11;
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(197); goto B197 end else begin D.Step(131); goto B131 end;
  B131:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 138;
    D.Invoke(D.Target(5),7);
    Exit;
  B138:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 2);
    if v4=0 then begin D.Step(149); goto B149 end else begin D.Step(146); goto B146 end;
  B146:
    D.Trap('TRAP 72');
    Exit;
  B149:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(158); goto B158 end else begin D.Step(155); goto B155 end;
  B155:
    D.Trap('TRAP 72');
    Exit;
  B158:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*5);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (9));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Check(v10);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Check(Int64(v13)+Int64(v11)*5);
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    D.Words[D.Check(Int64(v14)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v17) + (9));
    v19 := D.Words[D.Check(D.Frame^+7)];
    v20 := D.Check(v18);
    if (v19<0) or (v19>D.Words[D.Check(v20+1)]) then D.Trap('dynamic array range');
    v21 := D.Words[v20];
    v22 := D.Check(Int64(v21)+Int64(v19)*5);
    v23 := D.Words[D.Check(D.Frame^+9)];
    v24 := D.Words[D.Check(Int64(v23)+6)];
    D.Words[D.Check(Int64(v22)+4)] := v24;
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := LongInt(Int64(v25) + (1));
    D.Words[D.Check(D.Frame^+7)] := v26;
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := Ord(v26 > v27);
    if v28=0 then begin D.Step(131); goto B131 end else begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(215); goto B215 end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(200); goto B200 end;
  B215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B229, B249, B293, B335;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      229: goto B229;
      249: goto B249;
      293: goto B293;
      335: goto B335;
    else D.Trap('invalid continuation') end;
  B229:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(RolDWord(Cardinal(v3),12 and 31));
    v5 := v4 and (4095);
    D.Words[D.Global(8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord((Cardinal(1)<32) and Odd(Cardinal(v7) shr (1 and 31)));
    if v8=0 then begin D.Step(293); goto B293 end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65535);
    v4 := D.Words[D.Global(8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Global(4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(RorDWord(Cardinal(v7),16 and 31));
    v9 := v8 and (65535);
    v10 := D.Words[D.Global(8)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Global(5)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := v13 and (65535);
    v15 := D.Words[D.Global(8)];
    v16 := LongInt(Int64(v14) - (v15));
    D.Words[D.Global(6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(RorDWord(Cardinal(v18),16 and 31));
    v20 := v19 and (65535);
    v21 := D.Words[D.Global(8)];
    v22 := LongInt(Int64(v20) - (v21));
    D.Words[D.Global(7)] := v22;
    begin D.Step(335); goto B335 end;
  B293:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65535);
    v4 := D.Words[D.Global(8)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Global(4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(RorDWord(Cardinal(v7),16 and 31));
    v9 := v8 and (65535);
    v10 := D.Words[D.Global(8)];
    v11 := LongInt(Int64(v9) - (v10));
    D.Words[D.Global(5)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(RorDWord(Cardinal(v13),16 and 31));
    v15 := v14 and (65535);
    v16 := D.Words[D.Global(8)];
    v17 := LongInt(Int64(v15) + (v16));
    D.Words[D.Global(7)] := v17;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := v19 and (65535);
    v21 := D.Words[D.Global(8)];
    v22 := LongInt(Int64(v20) - (v21));
    D.Words[D.Global(6)] := v22;
    begin D.Step(335); goto B335 end;
  B335:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],32768);
    v2 := D.Global(6);
    Dec(D.Words[D.Check(v2)],32768);
    v3 := D.Global(5);
    Dec(D.Words[D.Check(v3)],32768);
    v4 := D.Global(7);
    Dec(D.Words[D.Check(v4)],32768);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(RorDWord(Cardinal(v6),12 and 31));
    v8 := v7 and (255);
    D.Words[D.Global(10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(RorDWord(Cardinal(v10),4 and 31));
    v12 := v11 and (255);
    D.Words[D.Global(9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := Ord((Cardinal(0)<32) and Odd(Cardinal(v14) shr (0 and 31)));
    D.Words[D.Global(11)] := v15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B381, B395, B396, B402, B404, B409, B414, B423, B442, B459, B464, B470, B475, B481, B486, B492, B507, B517, B525, B528, B533, B536, B538, B541, B544, B553, B558, B573, B583, B591, B594, B599, B602, B604, B634, B639, B669, B672, B681, B684, B692, B697;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      381: goto B381;
      395: goto B395;
      396: goto B396;
      402: goto B402;
      404: goto B404;
      409: goto B409;
      414: goto B414;
      423: goto B423;
      442: goto B442;
      459: goto B459;
      464: goto B464;
      470: goto B470;
      475: goto B475;
      481: goto B481;
      486: goto B486;
      492: goto B492;
      507: goto B507;
      517: goto B517;
      525: goto B525;
      528: goto B528;
      533: goto B533;
      536: goto B536;
      538: goto B538;
      541: goto B541;
      544: goto B544;
      553: goto B553;
      558: goto B558;
      573: goto B573;
      583: goto B583;
      591: goto B591;
      594: goto B594;
      599: goto B599;
      602: goto B602;
      604: goto B604;
      634: goto B634;
      639: goto B639;
      669: goto B669;
      672: goto B672;
      681: goto B681;
      684: goto B684;
      692: goto B692;
      697: goto B697;
    else D.Trap('invalid continuation') end;
  B381:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    if v5=0 then begin D.Step(396); goto B396 end else begin D.Step(395); goto B395 end;
  B395:
    D.ReturnFrame();
    Exit;
  B396:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 402;
    D.Invoke(D.Target(1),3);
    Exit;
  B402:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 15);
    if v2=0 then begin D.Step(442); goto B442 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(442); goto B442 end else begin D.Step(414); goto B414 end;
  B414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(442); goto B442 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (11));
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(404); goto B404 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord((Cardinal(0)<32) and Odd(Cardinal(v6) shr (0 and 31)));
    if v7=0 then begin D.Step(464); goto B464 end else begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    begin D.Step(464); goto B464 end;
  B464:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(475); goto B475 end else begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 1);
    begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(486); goto B486 end else begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 0);
    begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(681); goto B681 end else begin D.Step(492); goto B492 end;
  B492:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(553); goto B553 end else begin D.Step(507); goto B507 end;
  B507:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    if v6=0 then begin D.Step(544); goto B544 end else begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    D.ResultWord(v5);
    PC := 525;
    D.Enter(3,D.Frame^);
    Exit;
  B525:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(541); goto B541 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(536); goto B536 end end else begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(536); goto B536 end;
  B536:
    v1 := D.Argument();
    if v1=0 then begin D.Step(541); goto B541 end else begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(541); goto B541 end;
  B541:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(507); goto B507 end else begin D.Step(553); goto B553 end;
  B553:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 558;
    D.Invoke(D.Target(6),3);
    Exit;
  B558:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(681); goto B681 end else begin D.Step(573); goto B573 end;
  B573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    if v6=0 then begin D.Step(672); goto B672 end else begin D.Step(583); goto B583 end;
  B583:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(Int64(v3)+Int64(v4)*3);
    D.ResultWord(v5);
    PC := 591;
    D.Enter(3,D.Frame^);
    Exit;
  B591:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(639); goto B639 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 <> v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(602); goto B602 end end else begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(602); goto B602 end;
  B602:
    v1 := D.Argument();
    if v1=0 then begin D.Step(639); goto B639 end else begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v13)+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v15)+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 634;
    D.Invoke(D.Target(6),2);
    Exit;
  B634:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Global(9)] := 0;
    begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v13)+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v15)+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 669;
    D.Invoke(D.Target(6),2);
    Exit;
  B669:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(573); goto B573 end else begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(697); goto B697 end else begin D.Step(692); goto B692 end;
  B692:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(684); goto B684 end;
  B697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(Int64(v1)+0)];
    v4 := v3 and (255);
    v5 := D.Take();
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B711, B730, B731, B752, B754, B759, B764, B773, B792, B822, B829, B841, B860, B869;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      711: goto B711;
      730: goto B730;
      731: goto B731;
      752: goto B752;
      754: goto B754;
      759: goto B759;
      764: goto B764;
      773: goto B773;
      792: goto B792;
      822: goto B822;
      829: goto B829;
      841: goto B841;
      860: goto B860;
      869: goto B869;
    else D.Trap('invalid continuation') end;
  B711:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v4 <> 3);
    if v5=0 then begin D.Step(731); goto B731 end else begin D.Step(730); goto B730 end;
  B730:
    D.ReturnFrame();
    Exit;
  B731:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := v5 and not (255);
    v7 := SarLongInt(v6,8 and 31);
    v8 := D.Check(v2);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Check(D.Frame^+9);
    v12 := D.Words[D.Global(3)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 752;
    D.Invoke(D.Target(1),5);
    Exit;
  B752:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 15);
    if v2=0 then begin D.Step(792); goto B792 end else begin D.Step(759); goto B759 end;
  B759:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(792); goto B792 end else begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(792); goto B792 end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (11));
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(754); goto B754 end;
  B792:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    D.Words[D.Check(Int64(v7)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    D.Words[D.Check(Int64(v10)+3)] := v12;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+9)];
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := Ord(v14 >= 0);
    if v15=0 then begin D.Step(869); goto B869 end else begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 829;
    D.Invoke(D.Target(5),7);
    Exit;
  B829:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Pool()+2;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(860); goto B860 end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v4 and not (255);
    v6 := SarLongInt(v5,8 and 31);
    v7 := D.Check(v1);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Global(3)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 860;
    D.Invoke(D.Target(1),8);
    Exit;
  B860:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(822); goto B822 end else begin D.Step(869); goto B869 end;
  B869:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B870, B883, B889, B891, B896, B901, B910, B929, B958, B968, B978, B984;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      870: goto B870;
      883: goto B883;
      889: goto B889;
      891: goto B891;
      896: goto B896;
      901: goto B901;
      910: goto B910;
      929: goto B929;
      958: goto B958;
      968: goto B968;
      978: goto B978;
      984: goto B984;
    else D.Trap('invalid continuation') end;
  B870:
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
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 883;
    D.Invoke(D.Target(4),1);
    Exit;
  B883:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := D.Global(3);
    D.ResultWord(v2);
    PC := 889;
    D.Invoke(D.Target(1),1);
    Exit;
  B889:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(891); goto B891 end;
  B891:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 15);
    if v2=0 then begin D.Step(929); goto B929 end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(929); goto B929 end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(929); goto B929 end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Global(2)];
    v5 := LongInt(Int64(v4) + (11));
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v7);
    v8 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(891); goto B891 end;
  B929:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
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
    PC := 958;
    D.Invoke(D.Target(5),5);
    Exit;
  B958:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 968;
    D.Invoke(D.Target(5),5);
    Exit;
  B968:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 978;
    D.Invoke(D.Target(5),5);
    Exit;
  B978:
    v1 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 984;
    D.Invoke(D.Target(5),13);
    Exit;
  B984:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B986;
  begin
    case PC of
      986: goto B986;
    else D.Trap('invalid continuation') end;
  B986:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..215: Routine2;
    229..335: Routine3;
    381..697: Routine4;
    711..869: Routine5;
    870..984: Routine1;
    986..986: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
