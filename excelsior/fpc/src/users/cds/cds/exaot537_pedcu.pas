unit ExAot537_pedCU;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedCU.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init537(var Image: TCodeModule);
procedure Run537(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init537(var Image: TCodeModule);
  const DataBytes: array[0..143] of Byte = (
    112,101,100,67,85,0,0,0,238,197,32,200,215,193,212,201,204,207,32,208,193,205,209,212,201,46,0,0,234,16,0,0,
    116,0,0,0,87,2,0,0,50,3,0,0,199,3,0,0,18,3,0,0,103,2,0,0,28,3,0,0,48,5,0,0,
    145,4,0,0,231,4,0,0,176,8,0,0,86,12,0,0,157,10,0,0,116,13,0,0,184,13,0,0,162,5,0,0,
    13,6,0,0,79,15,0,0,172,6,0,0,58,1,0,0,97,4,0,0,137,8,0,0,158,8,0,0,47,12,0,0,
    68,12,0,0,128,14,0,0,141,14,0,0,154,14,0,0);

  begin with Image do begin
    Name := 'pedCU'; Path := Name+'.pas';
    Pool := 7; Procs := 29; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 543;
    Imports[2].Target := 55;
    Imports[3].Target := 544;
    Imports[4].Target := 541;
  end end;

procedure Run537(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B116, B128, B132, B134, B138, B151, B155, B171, B231, B289;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      116: goto B116;
      128: goto B128;
      132: goto B132;
      134: goto B134;
      138: goto B138;
      151: goto B151;
      155: goto B155;
      171: goto B171;
      231: goto B231;
      289: goto B289;
    else D.Trap('invalid continuation') end;
  B116:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 < 0);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(132); goto B132 end end else begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(132); goto B132 end;
  B132:
    v1 := D.Argument();
    if v1=0 then begin D.Step(138); goto B138 end else begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B138:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(155); goto B155 end else begin D.Step(151); goto B151 end;
  B151:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    D.ReturnFrame();
    Exit;
  B155:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(RolDWord(Cardinal(v3),12 and 31));
    v5 := v4 and (4095);
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord((Cardinal(1)<32) and Odd(Cardinal(v7) shr (1 and 31)));
    if v8=0 then begin D.Step(231); goto B231 end else begin D.Step(171); goto B171 end;
  B171:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(2)];
    v5 := v3 and (v4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Int64(v8) - (32768));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(RorDWord(Cardinal(v12),16 and 31));
    v14 := D.Words[D.Global(2)];
    v15 := v13 and (v14);
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (32768));
    D.Words[D.Check(Int64(v10)+1)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Global(2)];
    v24 := v22 and (v23);
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(Int64(v25)+4)];
    v27 := LongInt(Int64(v24) - (v26));
    v28 := LongInt(Int64(v27) - (32768));
    D.Words[D.Check(Int64(v20)+2)] := v28;
    v29 := D.Words[D.Check(D.Frame^+7)];
    v30 := D.Words[D.Check(D.Frame^+8)];
    v31 := D.Words[D.Check(Int64(v30)+1)];
    v32 := LongInt(RorDWord(Cardinal(v31),16 and 31));
    v33 := D.Words[D.Global(2)];
    v34 := v32 and (v33);
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := D.Words[D.Check(Int64(v35)+4)];
    v37 := LongInt(Int64(v34) - (v36));
    v38 := LongInt(Int64(v37) - (32768));
    D.Words[D.Check(Int64(v29)+3)] := v38;
    begin D.Step(289); goto B289 end;
  B231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(2)];
    v5 := v3 and (v4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := LongInt(Int64(v8) - (32768));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(RorDWord(Cardinal(v12),16 and 31));
    v14 := D.Words[D.Global(2)];
    v15 := v13 and (v14);
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    v18 := LongInt(Int64(v15) + (v17));
    v19 := LongInt(Int64(v18) - (32768));
    D.Words[D.Check(Int64(v10)+3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Global(2)];
    v24 := v22 and (v23);
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(Int64(v25)+4)];
    v27 := LongInt(Int64(v24) - (v26));
    v28 := LongInt(Int64(v27) - (32768));
    D.Words[D.Check(Int64(v20)+2)] := v28;
    v29 := D.Words[D.Check(D.Frame^+7)];
    v30 := D.Words[D.Check(D.Frame^+8)];
    v31 := D.Words[D.Check(Int64(v30)+1)];
    v32 := LongInt(RorDWord(Cardinal(v31),16 and 31));
    v33 := D.Words[D.Global(2)];
    v34 := v32 and (v33);
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := D.Words[D.Check(Int64(v35)+4)];
    v37 := LongInt(Int64(v34) - (v36));
    v38 := LongInt(Int64(v37) - (32768));
    D.Words[D.Check(Int64(v29)+1)] := v38;
    begin D.Step(289); goto B289 end;
  B289:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(RorDWord(Cardinal(v3),12 and 31));
    v5 := v4 and (255);
    D.Words[D.Check(Int64(v1)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(RorDWord(Cardinal(v8),4 and 31));
    v10 := v9 and (255);
    D.Words[D.Check(Int64(v6)+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := Ord((Cardinal(0)<32) and Odd(Cardinal(v13) shr (0 and 31)));
    D.Words[D.Check(Int64(v11)+7)] := v14;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B314, B330, B357, B385, B407, B434, B456, B482, B487, B489, B494, B496, B501, B503, B508, B510, B517, B521, B528, B532, B539, B543, B550, B554, B558, B564;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      314: goto B314;
      330: goto B330;
      357: goto B357;
      385: goto B385;
      407: goto B407;
      434: goto B434;
      456: goto B456;
      482: goto B482;
      487: goto B487;
      489: goto B489;
      494: goto B494;
      496: goto B496;
      501: goto B501;
      503: goto B503;
      508: goto B508;
      510: goto B510;
      517: goto B517;
      521: goto B521;
      528: goto B528;
      532: goto B532;
      539: goto B539;
      543: goto B543;
      550: goto B550;
      554: goto B554;
      558: goto B558;
      564: goto B564;
    else D.Trap('invalid continuation') end;
  B314:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(407); goto B407 end else begin D.Step(330); goto B330 end;
  B330:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (32768));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) + (32768));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := Ord(v14 > v16);
    if v17=0 then begin D.Step(385); goto B385 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (32768));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) + (32768));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := v14 or (2);
    D.Words[D.Check(Int64(v13)+2)] := v15;
    begin D.Step(482); goto B482 end;
  B385:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (32768));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) + (32768));
    D.Words[D.Check(D.Frame^+9)] := v12;
    begin D.Step(482); goto B482 end;
  B407:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (32768));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) + (32768));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := Ord(v14 > v16);
    if v17=0 then begin D.Step(456); goto B456 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (32768));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) + (32768));
    D.Words[D.Check(D.Frame^+9)] := v12;
    begin D.Step(482); goto B482 end;
  B456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (32768));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := LongInt(Int64(v11) + (32768));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := v14 or (2);
    D.Words[D.Check(Int64(v13)+2)] := v15;
    begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(489); goto B489 end else begin D.Step(487); goto B487 end;
  B487:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(496); goto B496 end else begin D.Step(494); goto B494 end;
  B494:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(503); goto B503 end else begin D.Step(501); goto B501 end;
  B501:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(510); goto B510 end else begin D.Step(508); goto B508 end;
  B508:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(521); goto B521 end else begin D.Step(517); goto B517 end;
  B517:
    D.Words[D.Check(D.Frame^+6)] := 65535;
    begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(532); goto B532 end else begin D.Step(528); goto B528 end;
  B528:
    D.Words[D.Check(D.Frame^+7)] := 65535;
    begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(543); goto B543 end else begin D.Step(539); goto B539 end;
  B539:
    D.Words[D.Check(D.Frame^+8)] := 65535;
    begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(554); goto B554 end else begin D.Step(550); goto B550 end;
  B550:
    D.Words[D.Check(D.Frame^+9)] := 65535;
    begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(564); goto B564 end else begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 or (1);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(RorDWord(Cardinal(v4),12 and 31));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := LongInt(RolDWord(Cardinal(v7),12 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := LongInt(RolDWord(Cardinal(v11),4 and 31));
    v13 := LongInt(Int64(v9) + (v12));
    Inc(D.Words[D.Check(v2)],v13);
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := LongInt(RolDWord(Cardinal(v16),16 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    D.Words[D.Check(Int64(v14)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := LongInt(RolDWord(Cardinal(v21),16 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    D.Words[D.Check(Int64(v19)+1)] := v23;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B599, B614;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      599: goto B599;
      614: goto B614;
    else D.Trap('invalid continuation') end;
  B599:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Check(Int64(v9)+Int64(v7)*3);
    D.ResultWord(v4);
    D.ResultWord(v10);
    PC := 614;
    D.Enter(20,D.Frame^);
    Exit;
  B614:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B615, B627, B634, B642, B648, B659, B666, B684, B686, B698, B707, B721, B724, B735, B756, B774, B784;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      615: goto B615;
      627: goto B627;
      634: goto B634;
      642: goto B642;
      648: goto B648;
      659: goto B659;
      666: goto B666;
      684: goto B684;
      686: goto B686;
      698: goto B698;
      707: goto B707;
      721: goto B721;
      724: goto B724;
      735: goto B735;
      756: goto B756;
      774: goto B774;
      784: goto B784;
    else D.Trap('invalid continuation') end;
  B615:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 627;
    D.Invoke(D.Target(2),13);
    Exit;
  B627:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(686); goto B686 end else begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(v3);
    PC := 642;
    D.Invoke(D.Target(2),5);
    Exit;
  B642:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(659); goto B659 end else begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 659;
    D.Invoke(D.Target(4),3);
    Exit;
  B659:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := 3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(666); goto B666 end else begin D.Step(684); goto B684 end;
  B684:
    begin D.Step(774); goto B774 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v7=0);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(774); goto B774 end else begin D.Step(698); goto B698 end;
  B698:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(686); goto B686 end else begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(v5) + (4));
    v7 := LongInt(Int64(3) * (v6));
    D.ResultWord(v2);
    D.ResultWord(v7);
    PC := 721;
    D.Invoke(D.Target(2),9);
    Exit;
  B721:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(735); goto B735 end else begin D.Step(724); goto B724 end;
  B724:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 735;
    D.Invoke(D.Target(4),3);
    Exit;
  B735:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) - (4));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v7 <= v9);
    if v10=0 then begin D.Step(774); goto B774 end else begin D.Step(756); goto B756 end;
  B756:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(756); goto B756 end else begin D.Step(774); goto B774 end;
  B774:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(v3);
    if (v4<0) or (v4>D.Words[D.Check(v5+1)]) then D.Trap('dynamic array range');
    v6 := D.Words[v5];
    v7 := D.Check(Int64(v6)+Int64(v4)*3);
    D.ResultWord(v1);
    D.ResultWord(v7);
    PC := 784;
    D.Enter(20,D.Frame^);
    Exit;
  B784:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B786, B793;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      786: goto B786;
      793: goto B793;
    else D.Trap('invalid continuation') end;
  B786:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 793;
    D.Enter(6,D.Frame^);
    Exit;
  B793:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B796;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      796: goto B796;
    else D.Trap('invalid continuation') end;
  B796:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Check(v4);
    if (v5<0) or (v5>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Check(Int64(v7)+Int64(v5)*3);
    D.Words[D.Check(D.Frame^+6)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+1)] := 0;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B818, B832, B833, B837, B844, B854, B860, B871, B887, B905, B906, B915, B918, B929, B943, B961, B966;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      818: goto B818;
      832: goto B832;
      833: goto B833;
      837: goto B837;
      844: goto B844;
      854: goto B854;
      860: goto B860;
      871: goto B871;
      887: goto B887;
      905: goto B905;
      906: goto B906;
      915: goto B915;
      918: goto B918;
      929: goto B929;
      943: goto B943;
      961: goto B961;
      966: goto B966;
    else D.Trap('invalid continuation') end;
  B818:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 >= v6);
    if v7=0 then begin D.Step(833); goto B833 end else begin D.Step(832); goto B832 end;
  B832:
    D.ReturnFrame();
    Exit;
  B833:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 837;
    D.Invoke(D.Target(2),13);
    Exit;
  B837:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(906); goto B906 end else begin D.Step(844); goto B844 end;
  B844:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 854;
    D.Invoke(D.Target(2),5);
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(871); goto B871 end else begin D.Step(860); goto B860 end;
  B860:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 871;
    D.Invoke(D.Target(4),3);
    Exit;
  B871:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(966); goto B966 end else begin D.Step(887); goto B887 end;
  B887:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(887); goto B887 end else begin D.Step(905); goto B905 end;
  B905:
    D.ReturnFrame();
    Exit;
  B906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(3) * (v3));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 915;
    D.Invoke(D.Target(2),9);
    Exit;
  B915:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(929); goto B929 end else begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 929;
    D.Invoke(D.Target(4),3);
    Exit;
  B929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(961); goto B961 end else begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(943); goto B943 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(966); goto B966 end;
  B966:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B967, B984, B994, B997, B1006, B1014, B1015, B1019, B1029, B1036, B1047, B1057, B1067, B1089, B1098, B1103, B1106, B1112;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      967: goto B967;
      984: goto B984;
      994: goto B994;
      997: goto B997;
      1006: goto B1006;
      1014: goto B1014;
      1015: goto B1015;
      1019: goto B1019;
      1029: goto B1029;
      1036: goto B1036;
      1047: goto B1047;
      1057: goto B1057;
      1067: goto B1067;
      1089: goto B1089;
      1098: goto B1098;
      1103: goto B1103;
      1106: goto B1106;
      1112: goto B1112;
    else D.Trap('invalid continuation') end;
  B967:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1006); goto B1006 end else begin D.Step(984); goto B984 end;
  B984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Words[D.Check(Int64(v6)+2)];
    if v7=0 then begin D.Step(997); goto B997 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(997); goto B997 end;
  B997:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(984); goto B984 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord(v1 = v4);
    if v5=0 then begin D.Step(1015); goto B1015 end else begin D.Step(1014); goto B1014 end;
  B1014:
    D.ReturnFrame();
    Exit;
  B1015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1019;
    D.Invoke(D.Target(2),13);
    Exit;
  B1019:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+8);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) * (3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1029;
    D.Invoke(D.Target(2),5);
    Exit;
  B1029:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1047); goto B1047 end else begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1047;
    D.Invoke(D.Target(4),3);
    Exit;
  B1047:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Words[D.Check(Int64(v6)+2)];
    if v7=0 then begin D.Step(1089); goto B1089 end else begin D.Step(1067); goto B1067 end;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1048575) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Check(Int64(v8)+Int64(v6)*3);
    D.ForwardWords(v3,v9,3);
    v10 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1057); goto B1057 end else begin D.Step(1098); goto B1098 end;
  B1098:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1106); goto B1106 end else begin D.Step(1103); goto B1103 end;
  B1103:
    D.Trap('TRAP 72');
    Exit;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1112;
    D.Invoke(D.Target(2),7);
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(Int64(v3)+3)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1121, B1155, B1168;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1121: goto B1121;
      1155: goto B1155;
      1168: goto B1168;
    else D.Trap('invalid continuation') end;
  B1121:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 3+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v14) - (v16));
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := LongInt(Int64(v17) * (v18));
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := LongInt(Int64(v20) - (v22));
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := LongInt(Int64(v23) * (v24));
    v26 := Ord(v19 = v25);
    if v26=0 then begin D.ResultWord(0); begin D.Step(1168); goto B1168 end end else begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v7) - (v9));
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v10) * (v11));
    v13 := Ord(v6 = v12);
    D.ResultWord(v13);
    begin D.Step(1168); goto B1168 end;
  B1168:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1169, B1185, B1189, B1195, B1200, B1202, B1204, B1238, B1243, B1245, B1250, B1253;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1169: goto B1169;
      1185: goto B1185;
      1189: goto B1189;
      1195: goto B1195;
      1200: goto B1200;
      1202: goto B1202;
      1204: goto B1204;
      1238: goto B1238;
      1243: goto B1243;
      1245: goto B1245;
      1250: goto B1250;
      1253: goto B1253;
    else D.Trap('invalid continuation') end;
  B1169:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(1204); goto B1204 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1204); goto B1204 end else begin D.Step(1189); goto B1189 end;
  B1189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1200); goto B1200 end;
  B1200:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1202:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 >= 0);
    if v26=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1243); goto B1243 end;
  B1243:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1253); goto B1253 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1253:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1255, B1271, B1275, B1277, B1311, B1316, B1318, B1323, B1326;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1255: goto B1255;
      1271: goto B1271;
      1275: goto B1275;
      1277: goto B1277;
      1311: goto B1311;
      1316: goto B1316;
      1318: goto B1318;
      1323: goto B1323;
      1326: goto B1326;
    else D.Trap('invalid continuation') end;
  B1255:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(1277); goto B1277 end else begin D.Step(1271); goto B1271 end;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1277); goto B1277 end else begin D.Step(1275); goto B1275 end;
  B1275:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 > 0);
    if v26=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1316); goto B1316 end;
  B1316:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1326); goto B1326 end else begin D.Step(1323); goto B1323 end;
  B1323:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1326:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1328, B1346, B1359, B1368, B1376, B1389, B1394, B1406;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      1328: goto B1328;
      1346: goto B1346;
      1359: goto B1359;
      1368: goto B1368;
      1376: goto B1376;
      1389: goto B1389;
      1394: goto B1394;
      1406: goto B1406;
    else D.Trap('invalid continuation') end;
  B1328:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := v6 or (v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(1359); goto B1359 end else begin D.Step(1346); goto B1346 end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B1359:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1368;
    D.Enter(9,D.Frame^);
    Exit;
  B1368:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1389); goto B1389 end else begin D.Step(1376); goto B1376 end;
  B1376:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B1389:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B1406:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := -(v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) + (v14));
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := RealBits(v17);
    v19 := RealBits(RealValue(v18) * RealValue(v18));
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v20) * (v20));
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := LongInt(Int64(v22) * (v22));
    v24 := LongInt(Int64(v21) + (v23));
    v25 := RealBits(v24);
    if RealValue(v25)=0 then D.Trap('real division by zero');
    v26 := RealBits(RealValue(v19) / RealValue(v25));
    v27 := Trunc(RealValue(v26));
    D.ResultWord(v27);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1442, B1460, B1463, B1470, B1471, B1527, B1531, B1536, B1537, B1548;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      1442: goto B1442;
      1460: goto B1460;
      1463: goto B1463;
      1470: goto B1470;
      1471: goto B1471;
      1527: goto B1527;
      1531: goto B1531;
      1536: goto B1536;
      1537: goto B1537;
      1548: goto B1548;
    else D.Trap('invalid continuation') end;
  B1442:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(1463); goto B1463 end else begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1463); goto B1463 end;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1471); goto B1471 end else begin D.Step(1470); goto B1470 end;
  B1470:
    D.ReturnFrame();
    Exit;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (32768));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (32768));
    v8 := LongInt(RolDWord(Cardinal(v7),16 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(Int64(v1)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) + (32768));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Int64(v15) + (32768));
    v17 := LongInt(RolDWord(Cardinal(v16),16 and 31));
    v18 := LongInt(Int64(v13) + (v17));
    D.Words[D.Check(Int64(v10)+1)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := LongInt(Int64(v19) + (2));
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := D.Check(v20);
    if (v22<0) or (v22>D.Words[D.Check(v23+1)]) then D.Trap('dynamic array range');
    v24 := D.Words[v23];
    v25 := D.Check(Int64(v24)+Int64(v22)*3);
    D.Words[D.Check(D.Frame^+8)] := v25;
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := LongInt(Int64(v26) + (2));
    v28 := D.Words[D.Check(D.Frame^+6)];
    v29 := D.Words[D.Check(Int64(v28)+3)];
    v30 := D.Check(v27);
    if (v29<0) or (v29>D.Words[D.Check(v30+1)]) then D.Trap('dynamic array range');
    v31 := D.Words[v30];
    v32 := D.Check(Int64(v31)+Int64(v29)*3);
    v33 := LongInt(Int64(v32) + (3));
    D.Words[D.Check(D.Frame^+9)] := v33;
    begin D.Step(1527); goto B1527 end;
  B1527:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1531); goto B1531 end;
  B1531:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.BoxesIntersect();
    v3 := D.Argument();
    if v3=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1536); goto B1536 end;
  B1536:
    D.ReturnFrame();
    Exit;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1527); goto B1527 end else begin D.Step(1548); goto B1548 end;
  B1548:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1549, B1569, B1579, B1586, B1596, B1618, B1637, B1641, B1676, B1681, B1683, B1684, B1688, B1698, B1707;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1549: goto B1549;
      1569: goto B1569;
      1579: goto B1579;
      1586: goto B1586;
      1596: goto B1596;
      1618: goto B1618;
      1637: goto B1637;
      1641: goto B1641;
      1676: goto B1676;
      1681: goto B1681;
      1683: goto B1683;
      1684: goto B1684;
      1688: goto B1688;
      1698: goto B1698;
      1707: goto B1707;
    else D.Trap('invalid continuation') end;
  B1549:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := Ord(v8 > v10);
    if v11=0 then begin D.Step(1579); goto B1579 end else begin D.Step(1569); goto B1569 end;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    begin D.Step(1579); goto B1579 end;
  B1579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1596); goto B1596 end else begin D.Step(1586); goto B1586 end;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    begin D.Step(1596); goto B1596 end;
  B1596:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(D.Frame^+12)] := v8;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := Ord(v10 >= 0);
    if v11=0 then begin D.Step(1707); goto B1707 end else begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(D.Frame^+13)] := v6;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(D.Frame^+16)] := v8;
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.Step(1698); goto B1698 end else begin D.Step(1637); goto B1637 end;
  B1637:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1688); goto B1688 end else begin D.Step(1641); goto B1641 end;
  B1641:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 <= v5);
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(2)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := Ord(v11 <= v12);
    v14 := v6 and (v13);
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(2)];
    v18 := v16 and (v17);
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := Ord(v18 >= v19);
    v21 := v14 and (v20);
    v22 := D.Words[D.Check(D.Frame^+13)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(RorDWord(Cardinal(v23),16 and 31));
    v25 := D.Words[D.Global(2)];
    v26 := v24 and (v25);
    v27 := D.Words[D.Check(D.Frame^+11)];
    v28 := Ord(v26 >= v27);
    v29 := v21 and (v28);
    if v29=0 then begin D.Step(1684); goto B1684 end else begin D.Step(1676); goto B1676 end;
  B1676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1681;
    D.IndirectCall();
    Exit;
  B1681:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1684); goto B1684 end else begin D.Step(1683); goto B1683 end;
  B1683:
    D.ReturnFrame();
    Exit;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(1688); goto B1688 end;
  B1688:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1637); goto B1637 end else begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1707); goto B1707 end;
  B1707:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1708, B1738, B1740, B1747, B1759, B1766, B1778, B1828, B1843, B1852, B1871, B1877, B1916, B1923, B1928, B1935, B2002, B2043, B2045, B2061, B2068, B2084, B2091, B2109, B2116, B2134, B2139, B2141, B2151, B2170, B2183;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48: LongInt;
  begin
    case PC of
      1708: goto B1708;
      1738: goto B1738;
      1740: goto B1740;
      1747: goto B1747;
      1759: goto B1759;
      1766: goto B1766;
      1778: goto B1778;
      1828: goto B1828;
      1843: goto B1843;
      1852: goto B1852;
      1871: goto B1871;
      1877: goto B1877;
      1916: goto B1916;
      1923: goto B1923;
      1928: goto B1928;
      1935: goto B1935;
      2002: goto B2002;
      2043: goto B2043;
      2045: goto B2045;
      2061: goto B2061;
      2068: goto B2068;
      2084: goto B2084;
      2091: goto B2091;
      2109: goto B2109;
      2116: goto B2116;
      2134: goto B2134;
      2139: goto B2139;
      2141: goto B2141;
      2151: goto B2151;
      2170: goto B2170;
      2183: goto B2183;
    else D.Trap('invalid continuation') end;
  B1708:
    D.SaveValues();
    D.Reserve(15);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 3+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    D.Words[D.Check(D.Frame^+21)] := 2147483520;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+22)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 0;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := Ord((Cardinal(1)<32) and Odd(Cardinal(v8) shr (1 and 31)));
    if v9=0 then begin D.Step(1740); goto B1740 end else begin D.Step(1738); goto B1738 end;
  B1738:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1740:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1759); goto B1759 end else begin D.Step(1747); goto B1747 end;
  B1747:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    begin D.Step(1759); goto B1759 end;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1778); goto B1778 end else begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (8));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v12) - (v13));
    D.Words[D.Check(D.Frame^+10)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := LongInt(Int64(v16) + (v17));
    D.Words[D.Check(D.Frame^+12)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := LongInt(Int64(v20) - (v22));
    D.Words[D.Check(D.Frame^+13)] := v23;
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(Int64(v24)+3)];
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(Int64(v26)+1)];
    v28 := LongInt(Int64(v25) - (v27));
    D.Words[D.Check(D.Frame^+14)] := v28;
    D.Words[D.Check(D.Frame^+17)] := 0;
    v29 := D.Words[D.Check(D.Frame^-2)];
    v30 := D.Words[D.Check(Int64(v29)+1)];
    D.Words[D.Check(D.Frame^+23)] := v30;
    v31 := Ord(v30 >= 0);
    if v31=0 then begin D.Step(2183); goto B2183 end else begin D.Step(1828); goto B1828 end;
  B1828:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    D.Words[D.Check(D.Frame^+20)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(2170); goto B2170 end else begin D.Step(1843); goto B1843 end;
  B1843:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2170); goto B2170 end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+21)] := v2;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+24)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(2170); goto B2170 end else begin D.Step(1871); goto B1871 end;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(2151); goto B2151 end else begin D.Step(1877); goto B1877 end;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 <= v5);
    v7 := D.Words[D.Check(D.Frame^+21)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(2)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := Ord(v11 <= v12);
    v14 := v6 and (v13);
    v15 := D.Words[D.Check(D.Frame^+21)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(2)];
    v18 := v16 and (v17);
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := Ord(v18 >= v19);
    v21 := v14 and (v20);
    v22 := D.Words[D.Check(D.Frame^+21)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(RorDWord(Cardinal(v23),16 and 31));
    v25 := D.Words[D.Global(2)];
    v26 := v24 and (v25);
    v27 := D.Words[D.Check(D.Frame^+10)];
    v28 := Ord(v26 >= v27);
    v29 := v21 and (v28);
    if v29=0 then begin D.Step(2151); goto B2151 end else begin D.Step(1916); goto B1916 end;
  B1916:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+22)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1923;
    D.Enter(1,D.Frame^);
    Exit;
  B1923:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(2151); goto B2151 end else begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(2151); goto B2151 end else begin D.Step(1935); goto B1935 end;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) * (v4));
    D.Words[D.Check(D.Frame^+19)] := v5;
    v6 := D.Words[D.Check(D.Frame^+22)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+22)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+15)] := v10;
    v11 := D.Words[D.Check(D.Frame^+22)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := D.Words[D.Check(D.Frame^+22)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v12) - (v14));
    D.Words[D.Check(D.Frame^+16)] := v15;
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(D.Frame^+22)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := LongInt(Int64(v18) - (v20));
    v22 := LongInt(Int64(v16) * (v21));
    v23 := D.Words[D.Check(D.Frame^+14)];
    v24 := D.Words[D.Check(D.Frame^+22)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(Int64(v26)+0)];
    v28 := LongInt(Int64(v25) - (v27));
    v29 := LongInt(Int64(v23) * (v28));
    v30 := LongInt(Int64(v22) - (v29));
    v31 := Ord(v30 >= 0);
    v32 := D.Words[D.Check(D.Frame^+13)];
    v33 := D.Words[D.Check(D.Frame^+22)];
    v34 := D.Words[D.Check(Int64(v33)+3)];
    v35 := D.Words[D.Check(D.Frame^+8)];
    v36 := D.Words[D.Check(Int64(v35)+1)];
    v37 := LongInt(Int64(v34) - (v36));
    v38 := LongInt(Int64(v32) * (v37));
    v39 := D.Words[D.Check(D.Frame^+14)];
    v40 := D.Words[D.Check(D.Frame^+22)];
    v41 := D.Words[D.Check(Int64(v40)+2)];
    v42 := D.Words[D.Check(D.Frame^+8)];
    v43 := D.Words[D.Check(Int64(v42)+0)];
    v44 := LongInt(Int64(v41) - (v43));
    v45 := LongInt(Int64(v39) * (v44));
    v46 := LongInt(Int64(v38) - (v45));
    v47 := Ord(v46 >= 0);
    v48 := Ord(v31 <> v47);
    if v48=0 then begin D.ResultWord(0); begin D.Step(2043); goto B2043 end end else begin D.Step(2002); goto B2002 end;
  B2002:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+22)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v1) * (v6));
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+22)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := LongInt(Int64(v8) * (v13));
    v15 := LongInt(Int64(v7) - (v14));
    v16 := Ord(v15 >= 0);
    v17 := D.Words[D.Check(D.Frame^+15)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := D.Words[D.Check(D.Frame^+22)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v19) - (v21));
    v23 := LongInt(Int64(v17) * (v22));
    v24 := D.Words[D.Check(D.Frame^+16)];
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(Int64(v25)+2)];
    v27 := D.Words[D.Check(D.Frame^+22)];
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := LongInt(Int64(v26) - (v28));
    v30 := LongInt(Int64(v24) * (v29));
    v31 := LongInt(Int64(v23) - (v30));
    v32 := Ord(v31 >= 0);
    v33 := Ord(v16 <> v32);
    D.ResultWord(v33);
    begin D.Step(2043); goto B2043 end;
  B2043:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2139); goto B2139 end end else begin D.Step(2045); goto B2045 end;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+22)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+22)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 2061;
    D.Enter(8,D.Frame^);
    Exit;
  B2061:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2139); goto B2139 end end else begin D.Step(2068); goto B2068 end;
  B2068:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+22)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+22)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 2084;
    D.Enter(8,D.Frame^);
    Exit;
  B2084:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2139); goto B2139 end end else begin D.Step(2091); goto B2091 end;
  B2091:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 2109;
    D.Enter(8,D.Frame^);
    Exit;
  B2109:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2139); goto B2139 end end else begin D.Step(2116); goto B2116 end;
  B2116:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+22)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 2134;
    D.Enter(8,D.Frame^);
    Exit;
  B2134:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2151); goto B2151 end else begin D.Step(2141); goto B2141 end;
  B2141:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2151:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+24)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1871); goto B1871 end else begin D.Step(2170); goto B2170 end;
  B2170:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+23)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1828); goto B1828 end else begin D.Step(2183); goto B2183 end;
  B2183:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2185;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2185: goto B2185;
    else D.Trap('invalid continuation') end;
  B2185:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>499) then D.Trap('range');
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := v8 and (31);
    if (v9<0) or (v9>31) then D.Trap('range');
    v10 := D.Check(v6);
    if Cardinal(v9)>31 then D.Trap('set element');
    D.Words[v10] := D.Words[v10] or (1 shl v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2206;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2206: goto B2206;
    else D.Trap('invalid continuation') end;
  B2206:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 and (31);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := SarLongInt(v7,5 and 31);
    if (v8<0) or (v8>499) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    v10 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v9) shr (v3 and 31)));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2224, B2249, B2256, B2258, B2265, B2283, B2285, B2293, B2299, B2307, B2315, B2322, B2329, B2331, B2334, B2349, B2351, B2369, B2390, B2397, B2401, B2408, B2410, B2414, B2421, B2426, B2438, B2448, B2452, B2459, B2464, B2476, B2488, B2492, B2499, B2504, B2516, B2526, B2530, B2537, B2542, B2554, B2566, B2575, B2582, B2584, B2587, B2589, B2594, B2600, B2618, B2622, B2624, B2636, B2638, B2640, B2649, B2653, B2663, B2712, B2715;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      2224: goto B2224;
      2249: goto B2249;
      2256: goto B2256;
      2258: goto B2258;
      2265: goto B2265;
      2283: goto B2283;
      2285: goto B2285;
      2293: goto B2293;
      2299: goto B2299;
      2307: goto B2307;
      2315: goto B2315;
      2322: goto B2322;
      2329: goto B2329;
      2331: goto B2331;
      2334: goto B2334;
      2349: goto B2349;
      2351: goto B2351;
      2369: goto B2369;
      2390: goto B2390;
      2397: goto B2397;
      2401: goto B2401;
      2408: goto B2408;
      2410: goto B2410;
      2414: goto B2414;
      2421: goto B2421;
      2426: goto B2426;
      2438: goto B2438;
      2448: goto B2448;
      2452: goto B2452;
      2459: goto B2459;
      2464: goto B2464;
      2476: goto B2476;
      2488: goto B2488;
      2492: goto B2492;
      2499: goto B2499;
      2504: goto B2504;
      2516: goto B2516;
      2526: goto B2526;
      2530: goto B2530;
      2537: goto B2537;
      2542: goto B2542;
      2554: goto B2554;
      2566: goto B2566;
      2575: goto B2575;
      2582: goto B2582;
      2584: goto B2584;
      2587: goto B2587;
      2589: goto B2589;
      2594: goto B2594;
      2600: goto B2600;
      2618: goto B2618;
      2622: goto B2622;
      2624: goto B2624;
      2636: goto B2636;
      2638: goto B2638;
      2640: goto B2640;
      2649: goto B2649;
      2653: goto B2653;
      2663: goto B2663;
      2712: goto B2712;
      2715: goto B2715;
    else D.Trap('invalid continuation') end;
  B2224:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := 3+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Reserve(500);
    D.Words[D.Check(D.Frame^+10)] := v4;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v7 = v9);
    if v10=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2249); goto B2249 end;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2256); goto B2256 end;
  B2256:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2258:
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 499;
    begin D.Step(2265); goto B2265 end;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>499) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2283); goto B2283 end;
  B2283:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2285); goto B2285 end;
  B2285:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2600); goto B2600 end else begin D.Step(2293); goto B2293 end;
  B2293:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2299;
    D.Enter(1,D.Frame^);
    Exit;
  B2299:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2307); goto B2307 end;
  B2307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2315); goto B2315 end;
  B2315:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2322); goto B2322 end;
  B2322:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2329); goto B2329 end;
  B2329:
    PC := 2331;
    D.Enter(23,D.Frame^);
    Exit;
  B2331:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2334); goto B2334 end;
  B2334:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+17)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2349;
    D.Enter(21,D.Frame^);
    Exit;
  B2349:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2351); goto B2351 end;
  B2351:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 2369;
    D.Enter(9,D.Frame^);
    Exit;
  B2369:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+17)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 2390;
    D.Enter(9,D.Frame^);
    Exit;
  B2390:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2410); goto B2410 end else begin D.Step(2397); goto B2397 end;
  B2397:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2410); goto B2410 end else begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2408); goto B2408 end;
  B2408:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2410:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2488); goto B2488 end else begin D.Step(2414); goto B2414 end;
  B2414:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2452); goto B2452 end else begin D.Step(2421); goto B2421 end;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2438); goto B2438 end else begin D.Step(2426); goto B2426 end;
  B2426:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(2448); goto B2448 end;
  B2438:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(2448); goto B2448 end;
  B2448:
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(2584); goto B2584 end;
  B2452:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2459); goto B2459 end;
  B2459:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2476); goto B2476 end else begin D.Step(2464); goto B2464 end;
  B2464:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(2584); goto B2584 end;
  B2476:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(2584); goto B2584 end;
  B2488:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2566); goto B2566 end else begin D.Step(2492); goto B2492 end;
  B2492:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2499); goto B2499 end;
  B2499:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2516); goto B2516 end else begin D.Step(2504); goto B2504 end;
  B2504:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(2526); goto B2526 end;
  B2516:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(2526); goto B2526 end;
  B2526:
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(2584); goto B2584 end;
  B2530:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2537); goto B2537 end;
  B2537:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2554); goto B2554 end else begin D.Step(2542); goto B2542 end;
  B2542:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(2584); goto B2584 end;
  B2554:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(2584); goto B2584 end;
  B2566:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2575); goto B2575 end;
  B2575:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2582); goto B2582 end;
  B2582:
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(2584); goto B2584 end;
  B2584:
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=0 then begin D.Step(2594); goto B2594 end else begin D.Step(2587); goto B2587 end;
  B2587:
    PC := 2589;
    D.Enter(22,D.Frame^);
    Exit;
  B2589:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2285); goto B2285 end;
  B2594:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2285); goto B2285 end;
  B2600:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(D.Frame^+15);
    v8 := D.Check(D.Frame^+16);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2618;
    D.Enter(19,D.Frame^);
    Exit;
  B2618:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2624); goto B2624 end else begin D.Step(2622); goto B2622 end;
  B2622:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2624:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2663); goto B2663 end else begin D.Step(2636); goto B2636 end;
  B2636:
    PC := 2638;
    D.Enter(23,D.Frame^);
    Exit;
  B2638:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2653); goto B2653 end else begin D.Step(2640); goto B2640 end;
  B2640:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2649;
    D.IndirectCall();
    Exit;
  B2649:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2653;
    D.Enter(7,D.Frame^);
    Exit;
  B2653:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2636); goto B2636 end else begin D.Step(2663); goto B2663 end;
  B2663:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v7)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.Words[D.Check(Int64(v10)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+17)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    if Cardinal(v14)>31 then D.Trap('set element');
    v15 := LongInt(Cardinal(1) shl v14);
    D.Words[D.Check(Int64(v13)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+17)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v16)+4)] := v17;
    v18 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v18)+6)] := 0;
    v19 := D.Words[D.Check(D.Frame^+17)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v19)+7)] := v20;
    v21 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v21);
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.SaveValues();
    v24 := D.Words[D.Check(D.Frame^-2)];
    v25 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v24);
    D.ResultWord(v25);
    PC := 2712;
    D.Enter(6,D.Frame^);
    Exit;
  B2712:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 2715;
    D.IndirectCall();
    Exit;
  B2715:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2717, B2737, B2744, B2745, B2757, B2761, B2766, B2773, B2784, B2787, B2801, B2818, B2825, B2829, B2866, B2877, B2880, B2904, B2907, B2915, B2918, B2920, B2931, B2934, B2958, B2961, B2969, B2972, B2974, B2978, B2983, B2993, B3001, B3008, B3011, B3019, B3022, B3024, B3028, B3033, B3043, B3051, B3058, B3061, B3069, B3072, B3074, B3083, B3090, B3095, B3097, B3104, B3107, B3118;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      2717: goto B2717;
      2737: goto B2737;
      2744: goto B2744;
      2745: goto B2745;
      2757: goto B2757;
      2761: goto B2761;
      2766: goto B2766;
      2773: goto B2773;
      2784: goto B2784;
      2787: goto B2787;
      2801: goto B2801;
      2818: goto B2818;
      2825: goto B2825;
      2829: goto B2829;
      2866: goto B2866;
      2877: goto B2877;
      2880: goto B2880;
      2904: goto B2904;
      2907: goto B2907;
      2915: goto B2915;
      2918: goto B2918;
      2920: goto B2920;
      2931: goto B2931;
      2934: goto B2934;
      2958: goto B2958;
      2961: goto B2961;
      2969: goto B2969;
      2972: goto B2972;
      2974: goto B2974;
      2978: goto B2978;
      2983: goto B2983;
      2993: goto B2993;
      3001: goto B3001;
      3008: goto B3008;
      3011: goto B3011;
      3019: goto B3019;
      3022: goto B3022;
      3024: goto B3024;
      3028: goto B3028;
      3033: goto B3033;
      3043: goto B3043;
      3051: goto B3051;
      3058: goto B3058;
      3061: goto B3061;
      3069: goto B3069;
      3072: goto B3072;
      3074: goto B3074;
      3083: goto B3083;
      3090: goto B3090;
      3095: goto B3095;
      3097: goto B3097;
      3104: goto B3104;
      3107: goto B3107;
      3118: goto B3118;
    else D.Trap('invalid continuation') end;
  B2717:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := 3+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := Ord(v7 = v9);
    if v10=0 then begin D.Step(2745); goto B2745 end else begin D.Step(2737); goto B2737 end;
  B2737:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(2745); goto B2745 end else begin D.Step(2744); goto B2744 end;
  B2744:
    D.ReturnFrame();
    Exit;
  B2745:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3118); goto B3118 end else begin D.Step(2757); goto B2757 end;
  B2757:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2761;
    D.Enter(1,D.Frame^);
    Exit;
  B2761:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(3107); goto B3107 end else begin D.Step(2766); goto B2766 end;
  B2766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(3107); goto B3107 end else begin D.Step(2773); goto B2773 end;
  B2773:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 2784;
    D.Enter(21,D.Frame^);
    Exit;
  B2784:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3107); goto B3107 end else begin D.Step(2787); goto B2787 end;
  B2787:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 2801;
    D.Enter(10,D.Frame^);
    Exit;
  B2801:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 2818;
    D.Enter(10,D.Frame^);
    Exit;
  B2818:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2974); goto B2974 end else begin D.Step(2825); goto B2825 end;
  B2825:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2974); goto B2974 end else begin D.Step(2829); goto B2829 end;
  B2829:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) * (v5));
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v11) * (v11));
    v13 := LongInt(Int64(v6) + (v12));
    D.Words[D.Check(D.Frame^+12)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    v18 := LongInt(Int64(v15) - (v17));
    v19 := LongInt(Int64(v18) * (v18));
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := LongInt(Int64(v21) - (v23));
    v25 := LongInt(Int64(v24) * (v24));
    v26 := LongInt(Int64(v19) + (v25));
    D.Words[D.Check(D.Frame^+13)] := v26;
    v27 := D.Words[D.Check(D.Frame^+12)];
    v28 := D.Words[D.Check(D.Frame^+13)];
    v29 := Ord(v27 < v28);
    if v29=0 then begin D.Step(2920); goto B2920 end else begin D.Step(2866); goto B2866 end;
  B2866:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 2877;
    D.IndirectCall();
    Exit;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2880;
    D.Enter(7,D.Frame^);
    Exit;
  B2880:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.SaveValues();
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 2904;
    D.Enter(6,D.Frame^);
    Exit;
  B2904:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 2907;
    D.IndirectCall();
    Exit;
  B2907:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2915;
    D.Enter(6,D.Frame^);
    Exit;
  B2915:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 2918;
    D.IndirectCall();
    Exit;
  B2918:
    begin D.Step(3107); goto B3107 end;
  B2920:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 2931;
    D.IndirectCall();
    Exit;
  B2931:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2934;
    D.Enter(7,D.Frame^);
    Exit;
  B2934:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v13);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.SaveValues();
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 2958;
    D.Enter(6,D.Frame^);
    Exit;
  B2958:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 2961;
    D.IndirectCall();
    Exit;
  B2961:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2969;
    D.Enter(6,D.Frame^);
    Exit;
  B2969:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 2972;
    D.IndirectCall();
    Exit;
  B2972:
    begin D.Step(3107); goto B3107 end;
  B2974:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3024); goto B3024 end else begin D.Step(2978); goto B2978 end;
  B2978:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2993); goto B2993 end else begin D.Step(2983); goto B2983 end;
  B2983:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(3001); goto B3001 end;
  B2993:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(3001); goto B3001 end;
  B3001:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3008;
    D.IndirectCall();
    Exit;
  B3008:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3011;
    D.Enter(7,D.Frame^);
    Exit;
  B3011:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3019;
    D.Enter(6,D.Frame^);
    Exit;
  B3019:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 3022;
    D.IndirectCall();
    Exit;
  B3022:
    begin D.Step(3107); goto B3107 end;
  B3024:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3074); goto B3074 end else begin D.Step(3028); goto B3028 end;
  B3028:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3043); goto B3043 end else begin D.Step(3033); goto B3033 end;
  B3033:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+3)] := v6;
    begin D.Step(3051); goto B3051 end;
  B3043:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    begin D.Step(3051); goto B3051 end;
  B3051:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3058;
    D.IndirectCall();
    Exit;
  B3058:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3061;
    D.Enter(7,D.Frame^);
    Exit;
  B3061:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3069;
    D.Enter(6,D.Frame^);
    Exit;
  B3069:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 3072;
    D.IndirectCall();
    Exit;
  B3072:
    begin D.Step(3107); goto B3107 end;
  B3074:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(3107); goto B3107 end else begin D.Step(3083); goto B3083 end;
  B3083:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3095); goto B3095 end end else begin D.Step(3090); goto B3090 end;
  B3090:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 <> v4);
    D.ResultWord(v5);
    begin D.Step(3095); goto B3095 end;
  B3095:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3107); goto B3107 end else begin D.Step(3097); goto B3097 end;
  B3097:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3104;
    D.IndirectCall();
    Exit;
  B3104:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3107;
    D.Enter(7,D.Frame^);
    Exit;
  B3107:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2757); goto B2757 end else begin D.Step(3118); goto B3118 end;
  B3118:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3119;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3119: goto B3119;
    else D.Trap('invalid continuation') end;
  B3119:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>499) then D.Trap('range');
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := v8 and (31);
    if (v9<0) or (v9>31) then D.Trap('range');
    v10 := D.Check(v6);
    if Cardinal(v9)>31 then D.Trap('set element');
    D.Words[v10] := D.Words[v10] or (1 shl v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3140;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      3140: goto B3140;
    else D.Trap('invalid continuation') end;
  B3140:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := v2 and (31);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := SarLongInt(v7,5 and 31);
    if (v8<0) or (v8>499) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    v10 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v9) shr (v3 and 31)));
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B3158, B3180, B3197, B3204, B3206, B3213, B3218, B3222, B3226, B3228, B3231, B3238, B3245, B3251, B3257, B3263, B3266, B3272, B3275, B3281, B3287, B3293, B3295, B3297, B3301, B3306, B3325, B3330, B3348, B3352, B3354, B3363, B3374, B3376, B3378, B3388, B3392, B3401, B3439, B3442;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      3158: goto B3158;
      3180: goto B3180;
      3197: goto B3197;
      3204: goto B3204;
      3206: goto B3206;
      3213: goto B3213;
      3218: goto B3218;
      3222: goto B3222;
      3226: goto B3226;
      3228: goto B3228;
      3231: goto B3231;
      3238: goto B3238;
      3245: goto B3245;
      3251: goto B3251;
      3257: goto B3257;
      3263: goto B3263;
      3266: goto B3266;
      3272: goto B3272;
      3275: goto B3275;
      3281: goto B3281;
      3287: goto B3287;
      3293: goto B3293;
      3295: goto B3295;
      3297: goto B3297;
      3301: goto B3301;
      3306: goto B3306;
      3325: goto B3325;
      3330: goto B3330;
      3348: goto B3348;
      3352: goto B3352;
      3354: goto B3354;
      3363: goto B3363;
      3374: goto B3374;
      3376: goto B3376;
      3378: goto B3378;
      3388: goto B3388;
      3392: goto B3392;
      3401: goto B3401;
      3439: goto B3439;
      3442: goto B3442;
    else D.Trap('invalid continuation') end;
  B3158:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Reserve(500);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+14)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 499;
    begin D.Step(3180); goto B3180 end;
  B3180:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>499) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3180); goto B3180 end else begin D.Step(3197); goto B3197 end;
  B3197:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3206); goto B3206 end else begin D.Step(3204); goto B3204 end;
  B3204:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(3206); goto B3206 end;
  B3206:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(3306); goto B3306 end else begin D.Step(3213); goto B3213 end;
  B3213:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3218;
    D.Enter(1,D.Frame^);
    Exit;
  B3218:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(3301); goto B3301 end else begin D.Step(3222); goto B3222 end;
  B3222:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    if v2=0 then begin D.Step(3301); goto B3301 end else begin D.Step(3226); goto B3226 end;
  B3226:
    PC := 3228;
    D.Enter(25,D.Frame^);
    Exit;
  B3228:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3301); goto B3301 end else begin D.Step(3231); goto B3231 end;
  B3231:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3301); goto B3301 end else begin D.Step(3238); goto B3238 end;
  B3238:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3301); goto B3301 end else begin D.Step(3245); goto B3245 end;
  B3245:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3301); goto B3301 end else begin D.Step(3251); goto B3251 end;
  B3251:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3301); goto B3301 end else begin D.Step(3257); goto B3257 end;
  B3257:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3266); goto B3266 end else begin D.Step(3263); goto B3263 end;
  B3263:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3266); goto B3266 end;
  B3266:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3275); goto B3275 end else begin D.Step(3272); goto B3272 end;
  B3272:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3275); goto B3275 end;
  B3275:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3295); goto B3295 end else begin D.Step(3281); goto B3281 end;
  B3281:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3295); goto B3295 end else begin D.Step(3287); goto B3287 end;
  B3287:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3295); goto B3295 end else begin D.Step(3293); goto B3293 end;
  B3293:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3295:
    PC := 3297;
    D.Enter(24,D.Frame^);
    Exit;
  B3297:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3206); goto B3206 end;
  B3301:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3206); goto B3206 end;
  B3306:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 31;
    begin D.Step(3325); goto B3325 end;
  B3325:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(3354); goto B3354 end else begin D.Step(3330); goto B3330 end;
  B3330:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Check(D.Frame^+12);
    v8 := D.Check(D.Frame^+13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 3348;
    D.Enter(19,D.Frame^);
    Exit;
  B3348:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(3354); goto B3354 end else begin D.Step(3352); goto B3352 end;
  B3352:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3354:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3325); goto B3325 end else begin D.Step(3363); goto B3363 end;
  B3363:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3401); goto B3401 end else begin D.Step(3374); goto B3374 end;
  B3374:
    PC := 3376;
    D.Enter(25,D.Frame^);
    Exit;
  B3376:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3392); goto B3392 end else begin D.Step(3378); goto B3378 end;
  B3378:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3388;
    D.IndirectCall();
    Exit;
  B3388:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3392;
    D.Enter(7,D.Frame^);
    Exit;
  B3392:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3374); goto B3374 end else begin D.Step(3401); goto B3401 end;
  B3401:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^-3)];
    D.Store(v17);
    v18 := D.Words[D.Check(D.Frame^-2)];
    v19 := D.Words[D.Check(D.Frame^-4)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.SaveValues();
    v20 := D.Words[D.Check(D.Frame^-4)];
    v21 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 3439;
    D.Enter(6,D.Frame^);
    Exit;
  B3439:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(1);
    PC := 3442;
    D.IndirectCall();
    Exit;
  B3442:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B3444, B3460, B3464, B3468, B3474, B3480, B3486, B3492, B3499, B3502, B3511;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3444: goto B3444;
      3460: goto B3460;
      3464: goto B3464;
      3468: goto B3468;
      3474: goto B3474;
      3480: goto B3480;
      3486: goto B3486;
      3492: goto B3492;
      3499: goto B3499;
      3502: goto B3502;
      3511: goto B3511;
    else D.Trap('invalid continuation') end;
  B3444:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3511); goto B3511 end else begin D.Step(3460); goto B3460 end;
  B3460:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3464;
    D.Enter(1,D.Frame^);
    Exit;
  B3464:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(3502); goto B3502 end else begin D.Step(3468); goto B3468 end;
  B3468:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3502); goto B3502 end else begin D.Step(3474); goto B3474 end;
  B3474:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3502); goto B3502 end else begin D.Step(3480); goto B3480 end;
  B3480:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3502); goto B3502 end else begin D.Step(3486); goto B3486 end;
  B3486:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3502); goto B3502 end else begin D.Step(3492); goto B3492 end;
  B3492:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 3499;
    D.IndirectCall();
    Exit;
  B3499:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3502;
    D.Enter(7,D.Frame^);
    Exit;
  B3502:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3460); goto B3460 end else begin D.Step(3511); goto B3511 end;
  B3511:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B3512, B3568, B3580, B3595, B3600, B3639, B3644, B3651, B3667, B3679, B3684, B3700, B3710;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      3512: goto B3512;
      3568: goto B3568;
      3580: goto B3580;
      3595: goto B3595;
      3600: goto B3600;
      3639: goto B3639;
      3644: goto B3644;
      3651: goto B3651;
      3667: goto B3667;
      3679: goto B3679;
      3684: goto B3684;
      3700: goto B3700;
      3710: goto B3710;
    else D.Trap('invalid continuation') end;
  B3512:
    D.SaveValues();
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+16)] := v1;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (32768));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) + (32768));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12) + (32768));
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := LongInt(Int64(v14) + (v15));
    v17 := LongInt(Int64(v16) + (32768));
    D.Words[D.Check(D.Frame^+12)] := v17;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v18 := D.Words[D.Check(D.Frame^-2)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    D.Words[D.Check(D.Frame^+18)] := v19;
    v20 := Ord(v19 >= 0);
    if v20=0 then begin D.Step(3710); goto B3710 end else begin D.Step(3568); goto B3568 end;
  B3568:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(3700); goto B3700 end else begin D.Step(3580); goto B3580 end;
  B3580:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+19)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(3700); goto B3700 end else begin D.Step(3595); goto B3595 end;
  B3595:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(3684); goto B3684 end else begin D.Step(3600); goto B3600 end;
  B3600:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(2)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 <= v5);
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(2)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := Ord(v11 <= v12);
    v14 := v6 and (v13);
    v15 := D.Words[D.Check(D.Frame^+17)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(2)];
    v18 := v16 and (v17);
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := Ord(v18 >= v19);
    v21 := v14 and (v20);
    v22 := D.Words[D.Check(D.Frame^+17)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(RorDWord(Cardinal(v23),16 and 31));
    v25 := D.Words[D.Global(2)];
    v26 := v24 and (v25);
    v27 := D.Words[D.Check(D.Frame^+11)];
    v28 := Ord(v26 >= v27);
    v29 := v21 and (v28);
    if v29=0 then begin D.Step(3684); goto B3684 end else begin D.Step(3639); goto B3639 end;
  B3639:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3644;
    D.Enter(1,D.Frame^);
    Exit;
  B3644:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(3684); goto B3684 end else begin D.Step(3651); goto B3651 end;
  B3651:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3667;
    D.Enter(8,D.Frame^);
    Exit;
  B3667:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) * (v4));
    v6 := D.Argument();
    v7 := Ord(v6 <= v5);
    if v7=0 then begin D.Step(3684); goto B3684 end else begin D.Step(3679); goto B3679 end;
  B3679:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B3684:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(3595); goto B3595 end else begin D.Step(3700); goto B3700 end;
  B3700:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3568); goto B3568 end else begin D.Step(3710); goto B3710 end;
  B3710:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3712, B3721, B3723;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3712: goto B3712;
      3721: goto B3721;
      3723: goto B3723;
    else D.Trap('invalid continuation') end;
  B3712:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(3723); goto B3723 end else begin D.Step(3721); goto B3721 end;
  B3721:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3725, B3734, B3736;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3725: goto B3725;
      3734: goto B3734;
      3736: goto B3736;
    else D.Trap('invalid continuation') end;
  B3725:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(3736); goto B3736 end else begin D.Step(3734); goto B3734 end;
  B3734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3736:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3738, B3811, B3844, B3846, B3858, B3864, B3876, B3882, B3896, B3902, B3914, B3918;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51: LongInt;
  begin
    case PC of
      3738: goto B3738;
      3811: goto B3811;
      3844: goto B3844;
      3846: goto B3846;
      3858: goto B3858;
      3864: goto B3864;
      3876: goto B3876;
      3882: goto B3882;
      3896: goto B3896;
      3902: goto B3902;
      3914: goto B3914;
      3918: goto B3918;
    else D.Trap('invalid continuation') end;
  B3738:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := LongInt(Int64(v5) * (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) - (v10));
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(D.Frame^+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^-2)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(D.Frame^+13)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^-1)];
    v22 := LongInt(Int64(v20) - (v21));
    D.Words[D.Check(D.Frame^+14)] := v22;
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Words[D.Check(Int64(v24)+7)];
    v26 := D.Words[D.Check(D.Frame^-1)];
    v27 := LongInt(Int64(v25) - (v26));
    v28 := LongInt(Int64(v23) * (v27));
    v29 := D.Words[D.Check(D.Frame^+14)];
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Words[D.Check(Int64(v30)+5)];
    v32 := D.Words[D.Check(D.Frame^-2)];
    v33 := LongInt(Int64(v31) - (v32));
    v34 := LongInt(Int64(v29) * (v33));
    v35 := LongInt(Int64(v28) - (v34));
    v36 := Ord(v35 >= 0);
    v37 := D.Words[D.Check(D.Frame^+13)];
    v38 := D.Words[D.Check(D.Frame^+4)];
    v39 := D.Words[D.Check(Int64(v38)+8)];
    v40 := D.Words[D.Check(D.Frame^-1)];
    v41 := LongInt(Int64(v39) - (v40));
    v42 := LongInt(Int64(v37) * (v41));
    v43 := D.Words[D.Check(D.Frame^+14)];
    v44 := D.Words[D.Check(D.Frame^+4)];
    v45 := D.Words[D.Check(Int64(v44)+6)];
    v46 := D.Words[D.Check(D.Frame^-2)];
    v47 := LongInt(Int64(v45) - (v46));
    v48 := LongInt(Int64(v43) * (v47));
    v49 := LongInt(Int64(v42) - (v48));
    v50 := Ord(v49 >= 0);
    v51 := Ord(v36 <> v50);
    if v51=0 then begin D.ResultWord(0); begin D.Step(3844); goto B3844 end end else begin D.Step(3811); goto B3811 end;
  B3811:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v1) * (v5));
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^-2)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v7) * (v11));
    v13 := LongInt(Int64(v6) - (v12));
    v14 := Ord(v13 >= 0);
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := LongInt(Int64(v16) - (v18));
    v20 := LongInt(Int64(v15) * (v19));
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(Int64(v23)+5)];
    v25 := LongInt(Int64(v22) - (v24));
    v26 := LongInt(Int64(v21) * (v25));
    v27 := LongInt(Int64(v20) - (v26));
    v28 := Ord(v27 >= 0);
    v29 := Ord(v14 <> v28);
    D.ResultWord(v29);
    begin D.Step(3844); goto B3844 end;
  B3844:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(3918); goto B3918 end end else begin D.Step(3846); goto B3846 end;
  B3846:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3858;
    D.Enter(8,D.Frame^);
    Exit;
  B3858:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3918); goto B3918 end end else begin D.Step(3864); goto B3864 end;
  B3864:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3876;
    D.Enter(8,D.Frame^);
    Exit;
  B3876:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3918); goto B3918 end end else begin D.Step(3882); goto B3882 end;
  B3882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3896;
    D.Enter(8,D.Frame^);
    Exit;
  B3896:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3918); goto B3918 end end else begin D.Step(3902); goto B3902 end;
  B3902:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3914;
    D.Enter(8,D.Frame^);
    Exit;
  B3914:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(3918); goto B3918 end;
  B3918:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B3919, B3951, B3961, B3964, B3974, B3979, B3981, B3989, B4002, B4007, B4012, B4068, B4085, B4102, B4119, B4138, B4148, B4169, B4190, B4195, B4203, B4211, B4219, B4227, B4235, B4241, B4244, B4270, B4274, B4283, B4289, B4292, B4301, B4304, B4310, B4320, B4328;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      3919: goto B3919;
      3951: goto B3951;
      3961: goto B3961;
      3964: goto B3964;
      3974: goto B3974;
      3979: goto B3979;
      3981: goto B3981;
      3989: goto B3989;
      4002: goto B4002;
      4007: goto B4007;
      4012: goto B4012;
      4068: goto B4068;
      4085: goto B4085;
      4102: goto B4102;
      4119: goto B4119;
      4138: goto B4138;
      4148: goto B4148;
      4169: goto B4169;
      4190: goto B4190;
      4195: goto B4195;
      4203: goto B4203;
      4211: goto B4211;
      4219: goto B4219;
      4227: goto B4227;
      4235: goto B4235;
      4241: goto B4241;
      4244: goto B4244;
      4270: goto B4270;
      4274: goto B4274;
      4283: goto B4283;
      4289: goto B4289;
      4292: goto B4292;
      4301: goto B4301;
      4304: goto B4304;
      4310: goto B4310;
      4320: goto B4320;
      4328: goto B4328;
    else D.Trap('invalid continuation') end;
  B3919:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+16)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(3974); goto B3974 end else begin D.Step(3951); goto B3951 end;
  B3951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Words[D.Check(Int64(v6)+2)];
    if v7=0 then begin D.Step(3964); goto B3964 end else begin D.Step(3961); goto B3961 end;
  B3961:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3964); goto B3964 end;
  B3964:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3951); goto B3951 end else begin D.Step(3974); goto B3974 end;
  B3974:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(3981); goto B3981 end else begin D.Step(3979); goto B3979 end;
  B3979:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3981:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 3989;
    D.Invoke(D.Target(2),1);
    Exit;
  B3989:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4148); goto B4148 end else begin D.Step(4002); goto B4002 end;
  B4002:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4007;
    D.Enter(1,D.Frame^);
    Exit;
  B4007:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(4138); goto B4138 end else begin D.Step(4012); goto B4012 end;
  B4012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(Int64(v6)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+18)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Words[D.Check(Int64(v9)+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+18)];
    v13 := D.Words[D.Check(D.Frame^+16)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    D.Words[D.Check(Int64(v12)+8)] := v14;
    v15 := D.Words[D.Check(D.Frame^+18)];
    v16 := D.Words[D.Check(D.Frame^+16)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    D.Words[D.Check(Int64(v15)+9)] := v17;
    v18 := D.Words[D.Check(D.Frame^+18)];
    v19 := D.Words[D.Check(D.Frame^+16)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    D.Words[D.Check(Int64(v18)+10)] := v20;
    v21 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v21);
    D.SaveValues();
    v22 := D.Words[D.Check(D.Frame^+18)];
    v23 := D.Words[D.Check(Int64(v22)+5)];
    v24 := D.Words[D.Check(D.Frame^+18)];
    v25 := D.Words[D.Check(Int64(v24)+6)];
    D.ResultWord(v23);
    D.ResultWord(v25);
    PC := 4068;
    D.Enter(26,D.Frame^);
    Exit;
  B4068:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 4085;
    D.Enter(27,D.Frame^);
    Exit;
  B4085:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+2)] := v5;
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 4102;
    D.Enter(26,D.Frame^);
    Exit;
  B4102:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+1)] := v5;
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 4119;
    D.Enter(27,D.Frame^);
    Exit;
  B4119:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+3)] := v5;
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+4)] := v8;
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v11)],1);
    begin D.Step(4138); goto B4138 end;
  B4138:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4002); goto B4002 end else begin D.Step(4148); goto B4148 end;
  B4148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+15)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+17)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(4320); goto B4320 end else begin D.Step(4169); goto B4169 end;
  B4169:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>65535) then D.Trap('range');
    v7 := D.Check(Int64(v4)+Int64(v6)*11);
    D.Words[D.Check(D.Frame^+13)] := v7;
    begin D.Step(4190); goto B4190 end;
  B4190:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4310); goto B4310 end else begin D.Step(4195); goto B4195 end;
  B4195:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(4304); goto B4304 end else begin D.Step(4203); goto B4203 end;
  B4203:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := v2 and (v4);
    if v5=0 then begin D.Step(4304); goto B4304 end else begin D.Step(4211); goto B4211 end;
  B4211:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4241); goto B4241 end end else begin D.Step(4219); goto B4219 end;
  B4219:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4241); goto B4241 end end else begin D.Step(4227); goto B4227 end;
  B4227:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(4241); goto B4241 end end else begin D.Step(4235); goto B4235 end;
  B4235:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(4241); goto B4241 end;
  B4241:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4304); goto B4304 end else begin D.Step(4244); goto B4244 end;
  B4244:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+18)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(D.Frame^+18)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    v14 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 4270;
    D.Enter(28,D.Frame^);
    Exit;
  B4270:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(4304); goto B4304 end else begin D.Step(4274); goto B4274 end;
  B4274:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    begin D.Step(4283); goto B4283 end;
  B4283:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(4292); goto B4292 end else begin D.Step(4289); goto B4289 end;
  B4289:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(4292); goto B4292 end;
  B4292:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(4283); goto B4283 end else begin D.Step(4301); goto B4301 end;
  B4301:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(4304); goto B4304 end;
  B4304:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(4190); goto B4190 end;
  B4310:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4169); goto B4169 end else begin D.Step(4320); goto B4320 end;
  B4320:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4328;
    D.Invoke(D.Target(2),2);
    Exit;
  B4328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4330;
  begin
    case PC of
      4330: goto B4330;
    else D.Trap('invalid continuation') end;
  B4330:
    D.Words[D.Global(2)] := 65535;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    116..289: Routine1;
    314..564: Routine20;
    599..614: Routine2;
    615..784: Routine6;
    786..793: Routine5;
    796..796: Routine7;
    818..966: Routine3;
    967..1112: Routine4;
    1121..1168: Routine21;
    1169..1253: Routine9;
    1255..1326: Routine10;
    1328..1406: Routine8;
    1442..1548: Routine16;
    1549..1707: Routine17;
    1708..2183: Routine19;
    2185..2185: Routine22;
    2206..2206: Routine23;
    2224..2715: Routine11;
    2717..3118: Routine13;
    3119..3119: Routine24;
    3140..3140: Routine25;
    3158..3442: Routine12;
    3444..3511: Routine14;
    3512..3710: Routine15;
    3712..3723: Routine26;
    3725..3736: Routine27;
    3738..3918: Routine28;
    3919..4328: Routine18;
    4330..4330: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
