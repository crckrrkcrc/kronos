unit ExAot398_Menu;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/Menu.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init398(var Image: TCodeModule);
procedure Run398(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init398(var Image: TCodeModule);
  const DataBytes: array[0..171] of Byte = (
    77,101,110,117,0,0,0,0,37,115,0,0,89,101,115,0,78,111,0,0,37,115,0,0,37,115,0,0,0,0,0,0,
    37,115,0,0,37,99,0,0,37,99,0,0,37,115,0,0,37,115,0,0,32,32,0,0,37,115,32,0,37,99,0,0,
    37,99,0,0,37,115,0,0,37,36,56,104,32,37,55,100,92,110,0,0,112,114,101,115,115,32,69,83,67,0,0,0,
    126,15,0,0,137,7,0,0,178,1,0,0,254,2,0,0,4,3,0,0,252,3,0,0,73,8,0,0,116,10,0,0,
    92,5,0,0,42,12,0,0,98,14,0,0,222,14,0,0,63,14,0,0,30,15,0,0,83,15,0,0,76,0,0,0,
    244,6,0,0,1,14,0,0,58,15,0,0);

  begin with Image do begin
    Name := 'Menu'; Path := Name+'.pas';
    Pool := 24; Procs := 19; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 404;
    Imports[1].Target := 403;
    Imports[2].Target := 55;
    Imports[3].Target := 34;
    Imports[4].Target := 420;
    Imports[5].Target := 408;
    Imports[6].Target := 416;
    Imports[7].Target := 32;
    Imports[8].Target := 0;
    Imports[9].Target := 407;
  end end;

procedure Run398(var PC: Integer; const D: TDirectContext);
  procedure Routine15;
  label B76, B92, B107, B116, B133, B135, B139, B154, B166, B171, B176, B181, B190, B195, B233, B237, B275, B277, B286, B294, B299, B305, B311, B317, B321, B323, B326, B334, B335, B352, B365, B376, B391, B402, B406, B428, B429, B433;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      76: goto B76;
      92: goto B92;
      107: goto B107;
      116: goto B116;
      133: goto B133;
      135: goto B135;
      139: goto B139;
      154: goto B154;
      166: goto B166;
      171: goto B171;
      176: goto B176;
      181: goto B181;
      190: goto B190;
      195: goto B195;
      233: goto B233;
      237: goto B237;
      275: goto B275;
      277: goto B277;
      286: goto B286;
      294: goto B294;
      299: goto B299;
      305: goto B305;
      311: goto B311;
      317: goto B317;
      321: goto B321;
      323: goto B323;
      326: goto B326;
      334: goto B334;
      335: goto B335;
      352: goto B352;
      365: goto B365;
      376: goto B376;
      391: goto B391;
      402: goto B402;
      406: goto B406;
      428: goto B428;
      429: goto B429;
      433: goto B433;
    else D.Trap('invalid continuation') end;
  B76:
    D.SaveValues();
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v1 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(133); goto B133 end end else begin D.Step(92); goto B92 end;
  B92:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    v8 := LongInt(Int64(v7) - (1));
    v9 := Ord(v1 >= v8);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(133); goto B133 end end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord(v1 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(133); goto B133 end end else begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.ExternalWord(D.Target(6),7);
    v9 := LongInt(Int64(2) + (v8));
    v10 := LongInt(Int64(v7) - (v9));
    v11 := Ord(v1 >= v10);
    D.ResultWord(v11);
    begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Argument();
    if v1=0 then begin D.Step(139); goto B139 end else begin D.Step(135); goto B135 end;
  B135:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(154); goto B154 end;
  B139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.ExternalWord(D.Target(6),5);
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    D.Words[D.Check(D.Frame^+14)] := v7;
    if Cardinal(v7)>31 then D.Trap('set element');
    v8 := LongInt(Cardinal(1) shl v7);
    D.Words[D.Check(D.Frame^+8)] := v8;
    begin D.Step(154); goto B154 end;
  B154:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(294); goto B294 end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 171;
    D.Invoke(D.Target(6),2);
    Exit;
  B171:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 176;
    D.Invoke(D.Target(6),1);
    Exit;
  B176:
    D.Words[D.Check(D.Frame^+10)] := 1;
    D.Words[D.Check(D.Frame^+15)] := 31;
    begin D.Step(181); goto B181 end;
  B181:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v2 xor (v4);
    v6 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v5) shr (v1 and 31)));
    if v6=0 then begin D.Step(277); goto B277 end else begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(237); goto B237 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.ExternalWord(D.Target(6),5);
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) - (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    v12 := LongInt(Int64(v11) - (2));
    v13 := D.Words[D.Check(D.Frame^+7)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) - (1));
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.ExternalWord(D.Target(6),5);
    v19 := LongInt(Int64(v17) * (v18));
    v20 := LongInt(Int64(v15) - (v19));
    D.ResultWord(1);
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(v20);
    D.ResultWord(4);
    PC := 233;
    D.Invoke(D.Target(6),13);
    Exit;
  B233:
    D.Release(1);
    begin D.Step(277); goto B277 end;
  B237:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.ExternalWord(D.Target(6),5);
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) - (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    v12 := LongInt(Int64(v11) - (2));
    v13 := D.Words[D.Check(D.Frame^+7)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) - (1));
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.ExternalWord(D.Target(6),5);
    v19 := LongInt(Int64(v17) * (v18));
    v20 := LongInt(Int64(v15) - (v19));
    D.ResultWord(1);
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(v20);
    D.ResultWord(0);
    PC := 275;
    D.Invoke(D.Target(6),13);
    Exit;
  B275:
    D.Release(1);
    begin D.Step(277); goto B277 end;
  B277:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(181); goto B181 end else begin D.Step(286); goto B286 end;
  B286:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 294;
    D.Invoke(D.Target(1),4);
    Exit;
  B294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 13);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(321); goto B321 end end else begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 150);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(321); goto B321 end end else begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 151);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(321); goto B321 end end else begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 141);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(321); goto B321 end end else begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 182);
    D.ResultWord(v2);
    begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Argument();
    if v1=0 then begin D.Step(433); goto B433 end else begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(335); goto B335 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 334;
    D.IndirectCall();
    Exit;
  B334:
    D.ReturnFrame();
    Exit;
  B335:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.ExternalWord(D.Target(6),7);
    v9 := LongInt(Int64(v7) - (v8));
    v10 := Ord(v1 >= v9);
    if v10=0 then begin D.Step(433); goto B433 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (2));
    v8 := Ord(v1 < v7);
    if v8=0 then begin D.Step(433); goto B433 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v4) + (4));
    v6 := Ord(v1 >= v5);
    if v6=0 then begin D.Step(429); goto B429 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := D.ExternalWord(D.Target(6),6);
    v6 := LongInt(Int64(4) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v1 < v7);
    if v8=0 then begin D.Step(429); goto B429 end else begin D.Step(391); goto B391 end;
  B391:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+12);
    v3 := D.Check(D.Frame^+13);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 402;
    D.Invoke(D.Target(1),10);
    Exit;
  B402:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 406;
    D.Invoke(D.Target(1),7);
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := SarLongInt(v3,5 and 31);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) + (7));
    D.Words[D.Check(Int64(v5)+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v11);
    PC := 428;
    D.Invoke(D.Target(1),6);
    Exit;
  B428:
    D.ReturnFrame();
    Exit;
  B429:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 433;
    D.Invoke(D.Target(1),8);
    Exit;
  B433:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B434, B459, B469, B490, B498, B501, B522, B543, B548, B550, B555, B585, B590, B612, B617, B622, B636, B641, B665, B681, B686, B698, B724, B734, B739, B746, B765;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      434: goto B434;
      459: goto B459;
      469: goto B469;
      490: goto B490;
      498: goto B498;
      501: goto B501;
      522: goto B522;
      543: goto B543;
      548: goto B548;
      550: goto B550;
      555: goto B555;
      585: goto B585;
      590: goto B590;
      612: goto B612;
      617: goto B617;
      622: goto B622;
      636: goto B636;
      641: goto B641;
      665: goto B665;
      681: goto B681;
      686: goto B686;
      698: goto B698;
      724: goto B724;
      734: goto B734;
      739: goto B739;
      746: goto B746;
      765: goto B765;
    else D.Trap('invalid continuation') end;
  B434:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(400);
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 124);
    if v5=0 then begin D.Step(490); goto B490 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+12)];
    if (v4<0) or (v4>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    v5 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v5)],1);
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(543); goto B543 end;
  B490:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(522); goto B522 end else begin D.Step(498); goto B498 end;
  B498:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(555); goto B555 end else begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+12)];
    if (v4<0) or (v4>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    v5 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v5)],1);
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(555); goto B555 end;
  B522:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+12)];
    if (v4<0) or (v4>79) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v8);
    v9 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(550); goto B550 end else begin D.Step(548); goto B548 end;
  B548:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(459); goto B459 end;
  B555:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Check(Int64(v4)+31);
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.ExternalWord(D.Target(6),5);
    v9 := LongInt(Int64(v7) * (v8));
    v10 := LongInt(Int64(v9) + (2));
    v11 := D.ExternalWord(D.Target(6),7);
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+14)] := v12;
    v13 := D.Check(D.Frame^+16);
    D.ResultWord(v13);
    D.ResultWord(2);
    PC := 585;
    D.Invoke(D.Target(5),4);
    Exit;
  B585:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 590;
    D.Invoke(D.Target(1),1);
    Exit;
  B590:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+16)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 612;
    D.Invoke(D.Target(6),1);
    Exit;
  B612:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 617;
    D.Invoke(D.Target(6),3);
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 622;
    D.Invoke(D.Target(6),2);
    Exit;
  B622:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 636;
    D.Invoke(D.Target(6),11);
    Exit;
  B636:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 641;
    D.Invoke(D.Target(6),2);
    Exit;
  B641:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^+15)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Words[D.Check(D.Frame^+15)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.ExternalWord(D.Target(6),5);
    v12 := LongInt(Int64(v10) - (v11));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v12);
    PC := 665;
    D.Invoke(D.Target(6),12);
    Exit;
  B665:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.ExternalWord(D.Target(6),7);
    v6 := LongInt(Int64(2) + (v5));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 681;
    D.Invoke(D.Target(6),12);
    Exit;
  B681:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 686;
    D.Invoke(D.Target(6),2);
    Exit;
  B686:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(734); goto B734 end else begin D.Step(698); goto B698 end;
  B698:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.ExternalWord(D.Target(6),5);
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v3) - (v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    if (v10<0) or (v10>19) then D.Trap('range');
    v11 := D.Check(Int64(v9)+Int64(v10)*20);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(79);
    PC := 724;
    D.Invoke(D.Target(6),23);
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(698); goto B698 end else begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 739;
    D.Invoke(D.Target(6),2);
    Exit;
  B739:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 746;
    D.Invoke(D.Target(6),15);
    Exit;
  B746:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Token(0,15);
    D.Words[D.Check(Int64(v1)+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v7);
    PC := 765;
    D.Invoke(D.Target(1),6);
    Exit;
  B765:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B766;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      766: goto B766;
    else D.Trap('invalid continuation') end;
  B766:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.CopyWords(v4,v1,v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B772, B797, B807, B828, B836, B839, B860, B881, B886, B888, B893, B919, B924, B939, B944, B949, B965, B970, B981, B1009, B1018;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      772: goto B772;
      797: goto B797;
      807: goto B807;
      828: goto B828;
      836: goto B836;
      839: goto B839;
      860: goto B860;
      881: goto B881;
      886: goto B886;
      888: goto B888;
      893: goto B893;
      919: goto B919;
      924: goto B924;
      939: goto B939;
      944: goto B944;
      949: goto B949;
      965: goto B965;
      970: goto B970;
      981: goto B981;
      1009: goto B1009;
      1018: goto B1018;
    else D.Trap('invalid continuation') end;
  B772:
    D.Reserve(11);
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
    v7 := D.Reserve(640);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 124);
    if v5=0 then begin D.Step(828); goto B828 end else begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(881); goto B881 end;
  B828:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(860); goto B860 end else begin D.Step(836); goto B836 end;
  B836:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(893); goto B893 end else begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    v5 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v5)],1);
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(893); goto B893 end;
  B860:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*20);
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>79) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v8);
    v9 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(881); goto B881 end;
  B881:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(888); goto B888 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(797); goto B797 end;
  B893:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Check(Int64(v4)+31);
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.ExternalWord(D.Target(6),5);
    v9 := LongInt(Int64(v7) * (v8));
    v10 := LongInt(Int64(v9) + (2));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Check(D.Frame^+13);
    D.ResultWord(v11);
    D.ResultWord(2);
    PC := 919;
    D.Invoke(D.Target(5),4);
    Exit;
  B919:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 924;
    D.Invoke(D.Target(1),1);
    Exit;
  B924:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v4);
    D.ResultWord(3);
    PC := 939;
    D.Invoke(D.Target(6),2);
    Exit;
  B939:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 944;
    D.Invoke(D.Target(6),1);
    Exit;
  B944:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 949;
    D.Invoke(D.Target(6),3);
    Exit;
  B949:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+12)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 965;
    D.Invoke(D.Target(6),11);
    Exit;
  B965:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 970;
    D.Invoke(D.Target(6),2);
    Exit;
  B970:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1018); goto B1018 end else begin D.Step(981); goto B981 end;
  B981:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.ExternalWord(D.Target(6),5);
    v8 := LongInt(Int64(v6) * (v7));
    v9 := LongInt(Int64(v4) - (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    if (v11<0) or (v11>31) then D.Trap('range');
    v12 := D.Check(Int64(v10)+Int64(v11)*20);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(79);
    PC := 1009;
    D.Invoke(D.Target(6),23);
    Exit;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(981); goto B981 end else begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1020, B1041, B1052, B1076, B1085, B1090, B1097, B1099, B1103, B1114, B1121, B1126, B1131, B1137, B1146, B1151, B1189, B1193, B1231, B1233, B1243, B1251, B1257, B1260, B1265, B1270, B1274, B1279, B1281, B1287, B1292, B1296, B1301, B1306, B1312, B1319, B1355, B1357, B1367, B1371;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1020: goto B1020;
      1041: goto B1041;
      1052: goto B1052;
      1076: goto B1076;
      1085: goto B1085;
      1090: goto B1090;
      1097: goto B1097;
      1099: goto B1099;
      1103: goto B1103;
      1114: goto B1114;
      1121: goto B1121;
      1126: goto B1126;
      1131: goto B1131;
      1137: goto B1137;
      1146: goto B1146;
      1151: goto B1151;
      1189: goto B1189;
      1193: goto B1193;
      1231: goto B1231;
      1233: goto B1233;
      1243: goto B1243;
      1251: goto B1251;
      1257: goto B1257;
      1260: goto B1260;
      1265: goto B1265;
      1270: goto B1270;
      1274: goto B1274;
      1279: goto B1279;
      1281: goto B1281;
      1287: goto B1287;
      1292: goto B1292;
      1296: goto B1296;
      1301: goto B1301;
      1306: goto B1306;
      1312: goto B1312;
      1319: goto B1319;
      1355: goto B1355;
      1357: goto B1357;
      1367: goto B1367;
      1371: goto B1371;
    else D.Trap('invalid continuation') end;
  B1020:
    D.SaveValues();
    D.Reserve(9);
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    PC := 1041;
    D.Invoke(D.Target(1),6);
    Exit;
  B1041:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1052;
    D.Invoke(D.Target(1),10);
    Exit;
  B1052:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v1) - (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+20)];
    D.Words[D.Check(D.Frame^+15)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := Ord(v12 <= 0);
    if v13<>0 then begin D.ResultWord(1); begin D.Step(1097); goto B1097 end end else begin D.Step(1076); goto B1076 end;
  B1076:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1097); goto B1097 end end else begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1097); goto B1097 end end else begin D.Step(1090); goto B1090 end;
  B1090:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v1 >= v4);
    D.ResultWord(v5);
    begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1103); goto B1103 end else begin D.Step(1099); goto B1099 end;
  B1099:
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(1114); goto B1114 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.ExternalWord(D.Target(6),5);
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+12)] := v4;
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    D.Words[D.Check(D.Frame^+14)] := v5;
    begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1121); goto B1121 end;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1126;
    D.Invoke(D.Target(6),2);
    Exit;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1131;
    D.Invoke(D.Target(6),1);
    Exit;
  B1131:
    D.Words[D.Check(D.Frame^+13)] := 1;
    D.Words[D.Check(D.Frame^+18)] := 31;
    begin D.Step(1137); goto B1137 end;
  B1137:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := v2 xor (v4);
    v6 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v5) shr (v1 and 31)));
    if v6=0 then begin D.Step(1233); goto B1233 end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1193); goto B1193 end else begin D.Step(1151); goto B1151 end;
  B1151:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.ExternalWord(D.Target(6),5);
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) - (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    v12 := LongInt(Int64(v11) - (2));
    v13 := D.Words[D.Check(D.Frame^+8)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) - (1));
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.ExternalWord(D.Target(6),5);
    v19 := LongInt(Int64(v17) * (v18));
    v20 := LongInt(Int64(v15) - (v19));
    D.ResultWord(1);
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(v20);
    D.ResultWord(4);
    PC := 1189;
    D.Invoke(D.Target(6),13);
    Exit;
  B1189:
    D.Release(1);
    begin D.Step(1233); goto B1233 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.ExternalWord(D.Target(6),5);
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) - (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    v12 := LongInt(Int64(v11) - (2));
    v13 := D.Words[D.Check(D.Frame^+8)];
    if v13=$7FFFFF80 then D.Trap('NIL');
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) - (1));
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.ExternalWord(D.Target(6),5);
    v19 := LongInt(Int64(v17) * (v18));
    v20 := LongInt(Int64(v15) - (v19));
    D.ResultWord(1);
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(v20);
    D.ResultWord(0);
    PC := 1231;
    D.Invoke(D.Target(6),13);
    Exit;
  B1231:
    D.Release(1);
    begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 1251;
    D.Invoke(D.Target(1),4);
    Exit;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 183);
    if v2=0 then begin D.Step(1041); goto B1041 end else begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(1292); goto B1292 end else begin D.Step(1260); goto B1260 end;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 1265;
    D.Invoke(D.Target(9),1);
    Exit;
  B1265:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    if v1=0 then begin D.Step(1281); goto B1281 end else begin D.Step(1270); goto B1270 end;
  B1270:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1274;
    D.Invoke(D.Target(1),7);
    Exit;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 1279;
    D.Invoke(D.Target(9),4);
    Exit;
  B1279:
    begin D.Step(1292); goto B1292 end;
  B1281:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1287;
    D.IndirectCall();
    Exit;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 1292;
    D.Invoke(D.Target(9),2);
    Exit;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1296;
    D.Invoke(D.Target(1),7);
    Exit;
  B1296:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1301;
    D.Invoke(D.Target(6),2);
    Exit;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1306;
    D.Invoke(D.Target(6),1);
    Exit;
  B1306:
    D.Words[D.Check(D.Frame^+13)] := 1;
    D.Words[D.Check(D.Frame^+18)] := 31;
    begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.ExternalWord(D.Target(6),5);
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) - (v6));
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(D.Frame^+8)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(Int64(v10) - (2));
    v12 := D.Words[D.Check(D.Frame^+8)];
    if v12=$7FFFFF80 then D.Trap('NIL');
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := LongInt(Int64(v14) + (1));
    v16 := D.ExternalWord(D.Target(6),5);
    v17 := LongInt(Int64(v15) * (v16));
    v18 := LongInt(Int64(v13) - (v17));
    v19 := LongInt(Int64(v18) - (2));
    D.ResultWord(1);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v19);
    D.ResultWord(0);
    PC := 1355;
    D.Invoke(D.Target(6),13);
    Exit;
  B1355:
    D.Release(1);
    begin D.Step(1357); goto B1357 end;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1312); goto B1312 end else begin D.Step(1367); goto B1367 end;
  B1367:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1371;
    D.Invoke(D.Target(1),7);
    Exit;
  B1371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1372, B1383, B1390, B1395, B1418, B1432, B1437, B1442, B1458, B1463, B1498, B1526, B1564, B1569, B1601, B1651, B1655, B1666, B1672, B1705, B1720, B1729, B1738, B1742, B1744, B1759, B1774, B1778;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1372: goto B1372;
      1383: goto B1383;
      1390: goto B1390;
      1395: goto B1395;
      1418: goto B1418;
      1432: goto B1432;
      1437: goto B1437;
      1442: goto B1442;
      1458: goto B1458;
      1463: goto B1463;
      1498: goto B1498;
      1526: goto B1526;
      1564: goto B1564;
      1569: goto B1569;
      1601: goto B1601;
      1651: goto B1651;
      1655: goto B1655;
      1666: goto B1666;
      1672: goto B1672;
      1705: goto B1705;
      1720: goto B1720;
      1729: goto B1729;
      1738: goto B1738;
      1742: goto B1742;
      1744: goto B1744;
      1759: goto B1759;
      1774: goto B1774;
      1778: goto B1778;
    else D.Trap('invalid continuation') end;
  B1372:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1395); goto B1395 end else begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1383); goto B1383 end;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Check(Int64(v4)+31);
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.ExternalWord(D.Target(6),5);
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v8) * (3));
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1418;
    D.Invoke(D.Target(1),1);
    Exit;
  B1418:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 1432;
    D.Invoke(D.Target(6),2);
    Exit;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1437;
    D.Invoke(D.Target(6),1);
    Exit;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1442;
    D.Invoke(D.Target(6),3);
    Exit;
  B1442:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+11)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 1458;
    D.Invoke(D.Target(6),11);
    Exit;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1463;
    D.Invoke(D.Target(6),2);
    Exit;
  B1463:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.ExternalWord(D.Target(6),5);
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Pool()+2;
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(2);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 1498;
    D.Invoke(D.Target(6),25);
    Exit;
  B1498:
    D.Release(3);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(3) * (v3));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.ExternalWord(D.Target(6),5);
    v6 := SarLongInt(v5,1 and 31);
    v7 := D.Pool()+3;
    v8 := -(1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 1526;
    D.Invoke(D.Target(6),25);
    Exit;
  B1526:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(3) * (v2));
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.ExternalWord(D.Target(6),5);
    v6 := SarLongInt(v5,1 and 31);
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.ExternalWord(D.Target(6),4);
    v9 := LongInt(Int64(6) * (v8));
    v10 := LongInt(Int64(v9) + (2));
    v11 := D.ExternalWord(D.Target(6),5);
    v12 := SarLongInt(v11,1 and 31);
    v13 := D.ExternalWord(D.Target(6),5);
    v14 := LongInt(Int64(v12) + (v13));
    v15 := LongInt(Int64(v14) + (2));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v15);
    PC := 1564;
    D.Invoke(D.Target(6),11);
    Exit;
  B1564:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1569;
    D.Invoke(D.Target(6),2);
    Exit;
  B1569:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.ExternalWord(D.Target(6),4);
    v7 := LongInt(Int64(5) * (v6));
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(Int64(v1)+1)] := v8;
    v9 := D.ExternalWord(D.Target(6),5);
    v10 := SarLongInt(v9,1 and 31);
    v11 := D.Pool()+4;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 1601;
    D.Invoke(D.Target(6),25);
    Exit;
  B1601:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+11)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := LongInt(Int64(5) * (v4));
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.ExternalWord(D.Target(6),5);
    v9 := SarLongInt(v8,1 and 31);
    v10 := LongInt(Int64(v9) - (2));
    v11 := D.Words[D.Check(D.Frame^+11)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.ExternalWord(D.Target(6),4);
    v15 := LongInt(Int64(3) * (v14));
    v16 := LongInt(Int64(v13) - (v15));
    v17 := LongInt(Int64(v16) + (2));
    v18 := D.ExternalWord(D.Target(6),5);
    v19 := SarLongInt(v18,1 and 31);
    v20 := D.ExternalWord(D.Target(6),5);
    v21 := LongInt(Int64(v19) + (v20));
    v22 := LongInt(Int64(v21) + (2));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v17);
    D.ResultWord(v22);
    PC := 1651;
    D.Invoke(D.Target(6),11);
    Exit;
  B1651:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1655;
    D.Invoke(D.Target(1),6);
    Exit;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    v4 := D.Check(D.Frame^+12);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1666;
    D.Invoke(D.Target(1),10);
    Exit;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 182);
    if v2=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1672); goto B1672 end;
  B1672:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v1) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    if v10=$7FFFFF80 then D.Trap('NIL');
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.ExternalWord(D.Target(6),5);
    v14 := SarLongInt(v13,1 and 31);
    v15 := D.ExternalWord(D.Target(6),5);
    v16 := LongInt(Int64(v14) + (v15));
    v17 := LongInt(Int64(v12) - (v16));
    v18 := Ord(v9 >= v17);
    if v18=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1705); goto B1705 end;
  B1705:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.ExternalWord(D.Target(6),5);
    v6 := SarLongInt(v5,1 and 31);
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Ord(v1 < v7);
    if v8=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1720); goto B1720 end;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(3) * (v2));
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1729); goto B1729 end;
  B1729:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(6) * (v2));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1742;
    D.Invoke(D.Target(1),2);
    Exit;
  B1742:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.ExternalWord(D.Target(6),4);
    v6 := LongInt(Int64(3) * (v5));
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Ord(v1 <= v7);
    if v8=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1759); goto B1759 end;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.ExternalWord(D.Target(6),4);
    v6 := LongInt(Int64(5) * (v5));
    v7 := LongInt(Int64(v4) - (v6));
    v8 := Ord(v1 > v7);
    if v8=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1774); goto B1774 end;
  B1774:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1778;
    D.Invoke(D.Target(1),2);
    Exit;
  B1778:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1780, B1788, B1791, B1797, B1816, B1831, B1842, B1857, B1868, B1872, B1891, B1892, B1903, B1919, B1923, B1924, B1928;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1780: goto B1780;
      1788: goto B1788;
      1791: goto B1791;
      1797: goto B1797;
      1816: goto B1816;
      1831: goto B1831;
      1842: goto B1842;
      1857: goto B1857;
      1868: goto B1868;
      1872: goto B1872;
      1891: goto B1891;
      1892: goto B1892;
      1903: goto B1903;
      1919: goto B1919;
      1923: goto B1923;
      1924: goto B1924;
      1928: goto B1928;
    else D.Trap('invalid continuation') end;
  B1780:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1788); goto B1788 end;
  B1788:
    D.Trap('TRAP 72');
    Exit;
  B1791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 182);
    if v2=0 then begin D.Step(1928); goto B1928 end else begin D.Step(1797); goto B1797 end;
  B1797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.ExternalWord(D.Target(6),7);
    v9 := LongInt(Int64(2) + (v8));
    v10 := LongInt(Int64(v7) - (v9));
    v11 := Ord(v4 >= v10);
    if v11=0 then begin D.Step(1928); goto B1928 end else begin D.Step(1816); goto B1816 end;
  B1816:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := LongInt(Int64(v7) - (2));
    v9 := Ord(v4 < v8);
    if v9=0 then begin D.Step(1928); goto B1928 end else begin D.Step(1831); goto B1831 end;
  B1831:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v4) + (4));
    v6 := Ord(v1 >= v5);
    if v6=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1842); goto B1842 end;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.ExternalWord(D.Target(6),6);
    v7 := LongInt(Int64(v5) + (v6));
    v8 := Ord(v1 < v7);
    if v8=0 then begin D.Step(1892); goto B1892 end else begin D.Step(1857); goto B1857 end;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1868;
    D.Invoke(D.Target(1),10);
    Exit;
  B1868:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1872;
    D.Invoke(D.Target(1),7);
    Exit;
  B1872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := SarLongInt(v3,5 and 31);
    D.Words[D.Check(Int64(v1)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v6) - (21));
    D.Words[D.Check(Int64(v5)+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    PC := 1891;
    D.Invoke(D.Target(1),6);
    Exit;
  B1891:
    D.ReturnFrame();
    Exit;
  B1892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := D.Check(Int64(v4)+24);
    v6 := Ord(v1 >= v5);
    if v6=0 then begin D.Step(1924); goto B1924 end else begin D.Step(1903); goto B1903 end;
  B1903:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := D.ExternalWord(D.Target(6),6);
    v6 := LongInt(Int64(24) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v1 < v7);
    if v8=0 then begin D.Step(1924); goto B1924 end else begin D.Step(1919); goto B1919 end;
  B1919:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1923;
    D.Invoke(D.Target(1),2);
    Exit;
  B1923:
    D.ReturnFrame();
    Exit;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1928;
    D.Invoke(D.Target(1),8);
    Exit;
  B1928:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1929, B1940, B1947, B1952, B1958, B1961, B1988, B1994, B1999, B2023, B2030, B2046, B2051, B2080, B2087, B2094, B2101, B2120;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1929: goto B1929;
      1940: goto B1940;
      1947: goto B1947;
      1952: goto B1952;
      1958: goto B1958;
      1961: goto B1961;
      1988: goto B1988;
      1994: goto B1994;
      1999: goto B1999;
      2023: goto B2023;
      2030: goto B2030;
      2046: goto B2046;
      2051: goto B2051;
      2080: goto B2080;
      2087: goto B2087;
      2094: goto B2094;
      2101: goto B2101;
      2120: goto B2120;
    else D.Trap('invalid continuation') end;
  B1929:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1940); goto B1940 end;
  B1940:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1952); goto B1952 end else begin D.Step(1947); goto B1947 end;
  B1947:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1940); goto B1940 end;
  B1952:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 20);
    if v2=0 then begin D.Step(1961); goto B1961 end else begin D.Step(1958); goto B1958 end;
  B1958:
    D.Words[D.Check(D.Frame^+8)] := 20;
    begin D.Step(1961); goto B1961 end;
  B1961:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Check(Int64(v4)+31);
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.ExternalWord(D.Target(6),7);
    v8 := LongInt(Int64(6) + (v7));
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.ExternalWord(D.Target(6),5);
    v11 := LongInt(Int64(v9) + (v10));
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 1988;
    D.Invoke(D.Target(1),1);
    Exit;
  B1988:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1994;
    D.Invoke(D.Target(6),2);
    Exit;
  B1994:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1999;
    D.Invoke(D.Target(6),1);
    Exit;
  B1999:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),7);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Cardinal(v4) shl (5 and 31));
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.ExternalWord(D.Target(6),7);
    v8 := LongInt(Int64(2) * (v7));
    v9 := LongInt(Int64(v8) + (2));
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(1);
    PC := 2023;
    D.Invoke(D.Target(6),13);
    Exit;
  B2023:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2030;
    D.Invoke(D.Target(6),2);
    Exit;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+10)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 2046;
    D.Invoke(D.Target(6),11);
    Exit;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2051;
    D.Invoke(D.Target(6),2);
    Exit;
  B2051:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 4;
    v4 := D.ExternalWord(D.Target(6),7);
    v5 := LongInt(Int64(5) + (v4));
    v6 := D.Pool()+5;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2080;
    D.Invoke(D.Target(6),25);
    Exit;
  B2080:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2087;
    D.Invoke(D.Target(6),2);
    Exit;
  B2087:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 2094;
    D.Invoke(D.Target(6),15);
    Exit;
  B2094:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 2101;
    D.Invoke(D.Target(6),15);
    Exit;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Token(0,16);
    D.Words[D.Check(Int64(v1)+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v7);
    PC := 2120;
    D.Invoke(D.Target(1),6);
    Exit;
  B2120:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2121, B2135, B2142, B2147, B2154, B2158, B2181, B2196, B2201, B2206, B2218, B2238, B2258, B2270, B2307, B2313, B2323, B2340, B2342, B2349, B2354, B2359, B2366, B2395, B2397, B2431, B2467, B2473, B2484, B2491, B2498, B2503, B2505, B2512, B2517, B2519, B2561, B2575, B2583, B2585, B2592, B2597, B2600, B2607, B2612, B2657, B2665, B2675;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2121: goto B2121;
      2135: goto B2135;
      2142: goto B2142;
      2147: goto B2147;
      2154: goto B2154;
      2158: goto B2158;
      2181: goto B2181;
      2196: goto B2196;
      2201: goto B2201;
      2206: goto B2206;
      2218: goto B2218;
      2238: goto B2238;
      2258: goto B2258;
      2270: goto B2270;
      2307: goto B2307;
      2313: goto B2313;
      2323: goto B2323;
      2340: goto B2340;
      2342: goto B2342;
      2349: goto B2349;
      2354: goto B2354;
      2359: goto B2359;
      2366: goto B2366;
      2395: goto B2395;
      2397: goto B2397;
      2431: goto B2431;
      2467: goto B2467;
      2473: goto B2473;
      2484: goto B2484;
      2491: goto B2491;
      2498: goto B2498;
      2503: goto B2503;
      2505: goto B2505;
      2512: goto B2512;
      2517: goto B2517;
      2519: goto B2519;
      2561: goto B2561;
      2575: goto B2575;
      2583: goto B2583;
      2585: goto B2585;
      2592: goto B2592;
      2597: goto B2597;
      2600: goto B2600;
      2607: goto B2607;
      2612: goto B2612;
      2657: goto B2657;
      2665: goto B2665;
      2675: goto B2675;
    else D.Trap('invalid continuation') end;
  B2121:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+14)] := v5;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2135); goto B2135 end;
  B2135:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2147); goto B2147 end else begin D.Step(2142); goto B2142 end;
  B2142:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2135); goto B2135 end;
  B2147:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2158); goto B2158 end else begin D.Step(2154); goto B2154 end;
  B2154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2158); goto B2158 end;
  B2158:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Check(Int64(v4)+31);
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.ExternalWord(D.Target(6),5);
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(v8) + (v8));
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 2181;
    D.Invoke(D.Target(1),1);
    Exit;
  B2181:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 2196;
    D.Invoke(D.Target(6),2);
    Exit;
  B2196:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2201;
    D.Invoke(D.Target(6),1);
    Exit;
  B2201:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2206;
    D.Invoke(D.Target(6),3);
    Exit;
  B2206:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2218;
    D.Invoke(D.Target(6),6);
    Exit;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Cardinal(v5) shl (5 and 31));
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+15)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 2238;
    D.Invoke(D.Target(6),6);
    Exit;
  B2238:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+15)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+15)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v10);
    PC := 2258;
    D.Invoke(D.Target(6),6);
    Exit;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2270;
    D.Invoke(D.Target(6),6);
    Exit;
  B2270:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(6),5);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.ExternalWord(D.Target(6),5);
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Pool()+6;
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(2);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 2307;
    D.Invoke(D.Target(6),25);
    Exit;
  B2307:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 2313;
    D.Invoke(D.Target(1),6);
    Exit;
  B2313:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2342); goto B2342 end else begin D.Step(2323); goto B2323 end;
  B2323:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+7;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 2340;
    D.Invoke(D.Target(7),4);
    Exit;
  B2340:
    D.Release(2);
    begin D.Step(2342); goto B2342 end;
  B2342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2359); goto B2359 end else begin D.Step(2349); goto B2349 end;
  B2349:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2359); goto B2359 end else begin D.Step(2354); goto B2354 end;
  B2354:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2342); goto B2342 end;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2366;
    D.Invoke(D.Target(6),2);
    Exit;
  B2366:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Pool()+8;
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 2395;
    D.Invoke(D.Target(6),25);
    Exit;
  B2395:
    D.Release(3);
    begin D.Step(2397); goto B2397 end;
  B2397:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(v4) * (v6));
    D.Words[D.Check(Int64(v2)+1)] := v7;
    v8 := D.Pool()+9;
    D.ResultWord(2);
    D.ResultWord(v8);
    D.ResultWord(2);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v9)+0)] := 127;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 2431;
    D.Invoke(D.Target(6),25);
    Exit;
  B2431:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(6),4);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := LongInt(Int64(v4) * (v6));
    D.Words[D.Check(Int64(v2)+1)] := v7;
    v8 := D.Pool()+10;
    D.ResultWord(2);
    D.ResultWord(v8);
    D.ResultWord(2);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v9)+0)] := 32;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 2467;
    D.Invoke(D.Target(6),25);
    Exit;
  B2467:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 2473;
    D.Invoke(D.Target(1),4);
    Exit;
  B2473:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Check(D.Frame^+12);
    v3 := D.Check(D.Frame^+13);
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2484;
    D.Invoke(D.Target(1),10);
    Exit;
  B2484:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 13);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2665); goto B2665 end else begin D.Step(2491); goto B2491 end;
  B2491:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 >= 32);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2503); goto B2503 end end else begin D.Step(2498); goto B2498 end;
  B2498:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 < 128);
    D.ResultWord(v2);
    begin D.Step(2503); goto B2503 end;
  B2503:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2517); goto B2517 end end else begin D.Step(2505); goto B2505 end;
  B2505:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 > 192);
    if v2=0 then begin D.Step(2585); goto B2585 end else begin D.Step(2512); goto B2512 end;
  B2512:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(2517); goto B2517 end;
  B2517:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2585); goto B2585 end else begin D.Step(2519); goto B2519 end;
  B2519:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v2);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Bytes[D.ByteIndex(v3,1)] := Byte(0);
    v4 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.ExternalWord(D.Target(6),4);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := LongInt(Int64(v7) * (v9));
    D.Words[D.Check(Int64(v5)+1)] := v10;
    v11 := D.Pool()+11;
    D.ResultWord(2);
    D.ResultWord(v11);
    D.ResultWord(2);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+17)];
    v13 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    D.RestoreValues(v12);
    D.ResultWord(0);
    PC := 2561;
    D.Invoke(D.Target(6),25);
    Exit;
  B2561:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(2585); goto B2585 end else begin D.Step(2575); goto B2575 end;
  B2575:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(2585); goto B2585 end else begin D.Step(2583); goto B2583 end;
  B2583:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2585); goto B2585 end;
  B2585:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 132);
    if v2=0 then begin D.Step(2600); goto B2600 end else begin D.Step(2592); goto B2592 end;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2600); goto B2600 end else begin D.Step(2597); goto B2597 end;
  B2597:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2600); goto B2600 end;
  B2600:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 131);
    if v2=0 then begin D.Step(2397); goto B2397 end else begin D.Step(2607); goto B2607 end;
  B2607:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2397); goto B2397 end else begin D.Step(2612); goto B2612 end;
  B2612:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Bytes[D.ByteIndex(v6,1)] := Byte(0);
    v7 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v7;
    v8 := D.Reserve(2);
    v9 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.ExternalWord(D.Target(6),4);
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(Int64(v11) + (1));
    v13 := LongInt(Int64(v10) * (v12));
    D.Words[D.Check(Int64(v8)+1)] := v13;
    v14 := D.Pool()+12;
    D.ResultWord(2);
    D.ResultWord(v14);
    D.ResultWord(2);
    D.SaveValues();
    v15 := D.Words[D.Check(D.Frame^+17)];
    v16 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v15)+0)] := v16;
    D.RestoreValues(v15);
    D.ResultWord(0);
    PC := 2657;
    D.Invoke(D.Target(6),25);
    Exit;
  B2657:
    D.Release(3);
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2397); goto B2397 end;
  B2665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v4);
    PC := 2675;
    D.Invoke(D.Target(1),2);
    Exit;
  B2675:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B2676, B2685, B2688, B2690, B2697, B2702, B2707, B2715, B2732, B2734, B2741, B2747, B2753, B2756, B2761, B2789, B2797, B2832, B2840, B2861, B2863, B2875, B2881, B2887, B2891, B2893, B2899, B2903, B2905, B2939, B2946, B2953, B2967, B2972, B2978, B2980, B2986, B2991, B2994, B3000, B3005, B3010, B3015, B3020, B3026, B3028, B3033, B3043, B3048, B3053, B3060, B3062, B3088, B3100, B3103, B3105;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2676: goto B2676;
      2685: goto B2685;
      2688: goto B2688;
      2690: goto B2690;
      2697: goto B2697;
      2702: goto B2702;
      2707: goto B2707;
      2715: goto B2715;
      2732: goto B2732;
      2734: goto B2734;
      2741: goto B2741;
      2747: goto B2747;
      2753: goto B2753;
      2756: goto B2756;
      2761: goto B2761;
      2789: goto B2789;
      2797: goto B2797;
      2832: goto B2832;
      2840: goto B2840;
      2861: goto B2861;
      2863: goto B2863;
      2875: goto B2875;
      2881: goto B2881;
      2887: goto B2887;
      2891: goto B2891;
      2893: goto B2893;
      2899: goto B2899;
      2903: goto B2903;
      2905: goto B2905;
      2939: goto B2939;
      2946: goto B2946;
      2953: goto B2953;
      2967: goto B2967;
      2972: goto B2972;
      2978: goto B2978;
      2980: goto B2980;
      2986: goto B2986;
      2991: goto B2991;
      2994: goto B2994;
      3000: goto B3000;
      3005: goto B3005;
      3010: goto B3010;
      3015: goto B3015;
      3020: goto B3020;
      3026: goto B3026;
      3028: goto B3028;
      3033: goto B3033;
      3043: goto B3043;
      3048: goto B3048;
      3053: goto B3053;
      3060: goto B3060;
      3062: goto B3062;
      3088: goto B3088;
      3100: goto B3100;
      3103: goto B3103;
      3105: goto B3105;
    else D.Trap('invalid continuation') end;
  B2676:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2688); goto B2688 end else begin D.Step(2685); goto B2685 end;
  B2685:
    D.Trap('TRAP 72');
    Exit;
  B2688:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2690); goto B2690 end;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2707); goto B2707 end else begin D.Step(2697); goto B2697 end;
  B2697:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2707); goto B2707 end else begin D.Step(2702); goto B2702 end;
  B2702:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2690); goto B2690 end;
  B2707:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2734); goto B2734 end else begin D.Step(2715); goto B2715 end;
  B2715:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+13;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 2732;
    D.Invoke(D.Target(7),4);
    Exit;
  B2732:
    D.Release(2);
    begin D.Step(2734); goto B2734 end;
  B2734:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v2);
    PC := 2741;
    D.Invoke(D.Target(1),13);
    Exit;
  B2741:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2747;
    D.Invoke(D.Target(6),2);
    Exit;
  B2747:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2753;
    D.Invoke(D.Target(6),1);
    Exit;
  B2753:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(2756); goto B2756 end;
  B2756:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2863); goto B2863 end else begin D.Step(2761); goto B2761 end;
  B2761:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Pool()+14;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(3);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 2789;
    D.Invoke(D.Target(6),25);
    Exit;
  B2789:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2797;
    D.Invoke(D.Target(6),1);
    Exit;
  B2797:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),4);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(Int64(v2)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Pool()+15;
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(2);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v11)+0)] := 171;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 2832;
    D.Invoke(D.Target(6),25);
    Exit;
  B2832:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2840;
    D.Invoke(D.Target(6),1);
    Exit;
  B2840:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.ExternalWord(D.Target(6),5);
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.ExternalWord(D.Target(6),5);
    D.ResultWord(v1);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2861;
    D.Invoke(D.Target(1),5);
    Exit;
  B2861:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Check(D.Frame^+12);
    v3 := D.Check(D.Frame^+13);
    v4 := D.Check(D.Frame^+15);
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2875;
    D.Invoke(D.Target(1),10);
    Exit;
  B2875:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 13);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3010); goto B3010 end else begin D.Step(2881); goto B2881 end;
  B2881:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 >= 32);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2891); goto B2891 end end else begin D.Step(2887); goto B2887 end;
  B2887:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 < 128);
    D.ResultWord(v2);
    begin D.Step(2891); goto B2891 end;
  B2891:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2903); goto B2903 end end else begin D.Step(2893); goto B2893 end;
  B2893:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 192);
    if v2=0 then begin D.Step(2980); goto B2980 end else begin D.Step(2899); goto B2899 end;
  B2899:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(2903); goto B2903 end;
  B2903:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2980); goto B2980 end else begin D.Step(2905); goto B2905 end;
  B2905:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.ExternalWord(D.Target(6),4);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(Int64(v2)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Pool()+16;
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(2);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 2939;
    D.Invoke(D.Target(6),25);
    Exit;
  B2939:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2980); goto B2980 end else begin D.Step(2946); goto B2946 end;
  B2946:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(2980); goto B2980 end else begin D.Step(2953); goto B2953 end;
  B2953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2980); goto B2980 end else begin D.Step(2967); goto B2967 end;
  B2967:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2978); goto B2978 end else begin D.Step(2972); goto B2972 end;
  B2972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(2978); goto B2978 end;
  B2978:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(2980); goto B2980 end;
  B2980:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 132);
    if v2=0 then begin D.Step(2994); goto B2994 end else begin D.Step(2986); goto B2986 end;
  B2986:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2994); goto B2994 end else begin D.Step(2991); goto B2991 end;
  B2991:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2994); goto B2994 end;
  B2994:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 = 131);
    if v2=0 then begin D.Step(2756); goto B2756 end else begin D.Step(3000); goto B3000 end;
  B3000:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2756); goto B2756 end else begin D.Step(3005); goto B3005 end;
  B3005:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2756); goto B2756 end;
  B3010:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    PC := 3015;
    D.Invoke(D.Target(1),14);
    Exit;
  B3015:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3026); goto B3026 end else begin D.Step(3020); goto B3020 end;
  B3020:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(3026); goto B3026 end;
  B3026:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(3028); goto B3028 end;
  B3028:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3048); goto B3048 end else begin D.Step(3033); goto B3033 end;
  B3033:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(3048); goto B3048 end else begin D.Step(3043); goto B3043 end;
  B3043:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3028); goto B3028 end;
  B3048:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(3060); goto B3060 end else begin D.Step(3053); goto B3053 end;
  B3053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B3060:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(3062); goto B3062 end;
  B3062:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) - (1));
    v13 := D.Words[D.Check(D.Frame^+4)];
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Bytes[D.ByteIndex(v10,v12)];
    v15 := Ord(v14=0);
    if v15<>0 then begin D.ResultWord(1); begin D.Step(3103); goto B3103 end end else begin D.Step(3088); goto B3088 end;
  B3088:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(3103); goto B3103 end end else begin D.Step(3100); goto B3100 end;
  B3100:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(3103); goto B3103 end;
  B3103:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3062); goto B3062 end else begin D.Step(3105); goto B3105 end;
  B3105:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B3114, B3132, B3139, B3151, B3154, B3156, B3163, B3169, B3177, B3179, B3184, B3187, B3190, B3195, B3197, B3324, B3329, B3343, B3352, B3357, B3362, B3369, B3371, B3382, B3387, B3392, B3398, B3403, B3409, B3419, B3424, B3474, B3481, B3486, B3501, B3505, B3516, B3541, B3554, B3566, B3574, B3580, B3584;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54: LongInt;
  begin
    case PC of
      3114: goto B3114;
      3132: goto B3132;
      3139: goto B3139;
      3151: goto B3151;
      3154: goto B3154;
      3156: goto B3156;
      3163: goto B3163;
      3169: goto B3169;
      3177: goto B3177;
      3179: goto B3179;
      3184: goto B3184;
      3187: goto B3187;
      3190: goto B3190;
      3195: goto B3195;
      3197: goto B3197;
      3324: goto B3324;
      3329: goto B3329;
      3343: goto B3343;
      3352: goto B3352;
      3357: goto B3357;
      3362: goto B3362;
      3369: goto B3369;
      3371: goto B3371;
      3382: goto B3382;
      3387: goto B3387;
      3392: goto B3392;
      3398: goto B3398;
      3403: goto B3403;
      3409: goto B3409;
      3419: goto B3419;
      3424: goto B3424;
      3474: goto B3474;
      3481: goto B3481;
      3486: goto B3486;
      3501: goto B3501;
      3505: goto B3505;
      3516: goto B3516;
      3541: goto B3541;
      3554: goto B3554;
      3566: goto B3566;
      3574: goto B3574;
      3580: goto B3580;
      3584: goto B3584;
    else D.Trap('invalid continuation') end;
  B3114:
    D.Reserve(14);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+14)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(3132); goto B3132 end;
  B3132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3184); goto B3184 end else begin D.Step(3139); goto B3139 end;
  B3139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := Ord(v4 = 30);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(3154); goto B3154 end end else begin D.Step(3151); goto B3151 end;
  B3151:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 10);
    D.ResultWord(v2);
    begin D.Step(3154); goto B3154 end;
  B3154:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3163); goto B3163 end else begin D.Step(3156); goto B3156 end;
  B3156:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(3179); goto B3179 end;
  B3163:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 32);
    if v2=0 then begin D.Step(3179); goto B3179 end else begin D.Step(3169); goto B3169 end;
  B3169:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3179); goto B3179 end else begin D.Step(3177); goto B3177 end;
  B3177:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(3179); goto B3179 end;
  B3179:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3132); goto B3132 end;
  B3184:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(3190); goto B3190 end else begin D.Step(3187); goto B3187 end;
  B3187:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3190); goto B3190 end;
  B3190:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 10);
    if v2=0 then begin D.Step(3197); goto B3197 end else begin D.Step(3195); goto B3195 end;
  B3195:
    D.Words[D.Check(D.Frame^+6)] := 10;
    begin D.Step(3197); goto B3197 end;
  B3197:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Check(Int64(v4)+31);
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.ExternalWord(D.Target(6),5);
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v10) + (2));
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := D.ExternalWord(D.Target(1),3);
    v16 := LongInt(Int64(v14) * (v15));
    D.Words[D.Check(D.Frame^+8)] := v16;
    v17 := D.Reserve(27);
    D.Words[D.Check(D.Frame^+12)] := v17;
    if v17=$7FFFFF80 then D.Trap('NIL');
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Reserve(v18);
    D.Words[D.Check(Int64(v17)+3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+12)];
    if v20=$7FFFFF80 then D.Trap('NIL');
    v21 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v20)+2)] := v21;
    v22 := D.Words[D.Check(D.Frame^+12)];
    if v22=$7FFFFF80 then D.Trap('NIL');
    v23 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v22)+1)] := v23;
    v24 := D.Words[D.Check(D.Frame^+12)];
    if v24=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v24)+13)] := 0;
    v25 := D.Words[D.Check(D.Frame^+12)];
    if v25=$7FFFFF80 then D.Trap('NIL');
    v26 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v25)+14)] := v26;
    v27 := D.Words[D.Check(D.Frame^+12)];
    if v27=$7FFFFF80 then D.Trap('NIL');
    v28 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v27)+15)] := v28;
    v29 := D.Words[D.Check(D.Frame^+12)];
    if v29=$7FFFFF80 then D.Trap('NIL');
    v30 := D.Words[D.Check(Int64(v29)+3)];
    if v30=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v30)+0)] := 0;
    v31 := D.Words[D.Check(D.Frame^+12)];
    if v31=$7FFFFF80 then D.Trap('NIL');
    v32 := D.Words[D.Check(Int64(v31)+3)];
    v33 := LongInt(Int64(v32) + (1));
    v34 := D.Words[D.Check(D.Frame^+12)];
    if v34=$7FFFFF80 then D.Trap('NIL');
    v35 := D.Words[D.Check(Int64(v34)+3)];
    v36 := D.Words[D.Check(D.Frame^+8)];
    v37 := LongInt(Int64(v36) - (1));
    D.ForwardWords(v33,v35,v37);
    v38 := D.Words[D.Check(D.Frame^+12)];
    if v38=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v38)+16)] := 0;
    v39 := D.Words[D.Check(D.Frame^+12)];
    if v39=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v39)+17)] := 0;
    v40 := D.Words[D.Check(D.Frame^+12)];
    if v40=$7FFFFF80 then D.Trap('NIL');
    v41 := D.Words[D.Check(D.Frame^+12)];
    if v41=$7FFFFF80 then D.Trap('NIL');
    v42 := D.Words[D.Check(Int64(v41)+3)];
    D.Words[D.Check(Int64(v40)+18)] := v42;
    v43 := D.Words[D.Check(D.Frame^+12)];
    if v43=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v43)+7)] := 2;
    v44 := D.Words[D.Check(D.Frame^+12)];
    if v44=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v44)+8)] := 50;
    v45 := D.Words[D.Check(D.Frame^+12)];
    if v45=$7FFFFF80 then D.Trap('NIL');
    v46 := D.Words[D.Check(D.Frame^+6)];
    v47 := LongInt(Cardinal(v46) shl (5 and 31));
    D.Words[D.Check(Int64(v45)+0)] := v47;
    v48 := D.Words[D.Check(D.Frame^+12)];
    if v48=$7FFFFF80 then D.Trap('NIL');
    v49 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v48)+14)] := v49;
    v50 := D.Words[D.Check(D.Frame^+12)];
    if v50=$7FFFFF80 then D.Trap('NIL');
    v51 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v50)+15)] := v51;
    v52 := D.Words[D.Check(D.Frame^+12)];
    if v52=$7FFFFF80 then D.Trap('NIL');
    v53 := -(1);
    D.Words[D.Check(Int64(v52)+4)] := v53;
    v54 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v54);
    D.ResultWord(1);
    PC := 3324;
    D.Invoke(D.Target(6),2);
    Exit;
  B3324:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3329;
    D.Invoke(D.Target(6),1);
    Exit;
  B3329:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 3343;
    D.Invoke(D.Target(6),12);
    Exit;
  B3343:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 3352;
    D.Invoke(D.Target(6),2);
    Exit;
  B3352:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3357;
    D.Invoke(D.Target(6),1);
    Exit;
  B3357:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3362;
    D.Invoke(D.Target(6),3);
    Exit;
  B3362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(3481); goto B3481 end else begin D.Step(3369); goto B3369 end;
  B3369:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(3371); goto B3371 end;
  B3371:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := Ord(v4=0);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(3424); goto B3424 end else begin D.Step(3382); goto B3382 end;
  B3382:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(3392); goto B3392 end else begin D.Step(3387); goto B3387 end;
  B3387:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3424); goto B3424 end;
  B3392:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 30);
    if v2=0 then begin D.Step(3403); goto B3403 end else begin D.Step(3398); goto B3398 end;
  B3398:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3424); goto B3424 end;
  B3403:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 32);
    if v2=0 then begin D.Step(3419); goto B3419 end else begin D.Step(3409); goto B3409 end;
  B3409:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(3419); goto B3419 end;
  B3419:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3371); goto B3371 end;
  B3424:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.ExternalWord(D.Target(6),5);
    v13 := LongInt(Int64(v11) * (v12));
    v14 := LongInt(Int64(v13) + (1));
    v15 := LongInt(Int64(v9) - (v14));
    v16 := D.Pool()+17;
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(2);
    D.SaveValues();
    v17 := D.Words[D.Check(D.Frame^+17)];
    v18 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v17)+0)] := v18;
    D.RestoreValues(v17);
    D.ResultWord(0);
    PC := 3474;
    D.Invoke(D.Target(6),25);
    Exit;
  B3474:
    D.Release(3);
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3362); goto B3362 end;
  B3481:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 3486;
    D.Invoke(D.Target(6),2);
    Exit;
  B3486:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(6),6);
    v4 := LongInt(Int64(10) + (v3));
    v5 := LongInt(Int64(v2) - (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3501;
    D.Invoke(D.Target(6),15);
    Exit;
  B3501:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 3505;
    D.Invoke(D.Target(1),6);
    Exit;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(D.Frame^+15);
    v3 := D.Check(D.Frame^+16);
    v4 := D.Check(D.Frame^+13);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3516;
    D.Invoke(D.Target(1),10);
    Exit;
  B3516:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v1) - (v4));
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+16)] := v9;
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    if v11=$7FFFFF80 then D.Trap('NIL');
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v12) - (10));
    v14 := Ord(v10 < v13);
    if v14=0 then begin D.Step(3505); goto B3505 end else begin D.Step(3541); goto B3541 end;
  B3541:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(6),6);
    v5 := LongInt(Int64(10) + (v4));
    v6 := LongInt(Int64(v3) - (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(3505); goto B3505 end else begin D.Step(3554); goto B3554 end;
  B3554:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(6),7);
    v5 := LongInt(Int64(v3) - (v4));
    v6 := Ord(v1 >= v5);
    if v6=0 then begin D.Step(3505); goto B3505 end else begin D.Step(3566); goto B3566 end;
  B3566:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(3505); goto B3505 end else begin D.Step(3574); goto B3574 end;
  B3574:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 182);
    if v2=0 then begin D.Step(3505); goto B3505 end else begin D.Step(3580); goto B3580 end;
  B3580:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 3584;
    D.Invoke(D.Target(1),7);
    Exit;
  B3584:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B3585, B3594, B3595, B3605, B3606, B3622, B3623, B3646;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3585: goto B3585;
      3594: goto B3594;
      3595: goto B3595;
      3605: goto B3605;
      3606: goto B3606;
      3622: goto B3622;
      3623: goto B3623;
      3646: goto B3646;
    else D.Trap('invalid continuation') end;
  B3585:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3595); goto B3595 end else begin D.Step(3594); goto B3594 end;
  B3594:
    D.ReturnFrame();
    Exit;
  B3595:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3606); goto B3606 end else begin D.Step(3605); goto B3605 end;
  B3605:
    D.ReturnFrame();
    Exit;
  B3606:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(3623); goto B3623 end else begin D.Step(3622); goto B3622 end;
  B3622:
    D.ReturnFrame();
    Exit;
  B3623:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    v9 := D.Check(Int64(v8)+71);
    D.ResultWord(v9);
    PC := 3646;
    D.Invoke(D.Target(2),12);
    Exit;
  B3646:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B3647, B3657;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3647: goto B3647;
      3657: goto B3657;
    else D.Trap('invalid continuation') end;
  B3647:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Check(Int64(v2)+71);
    D.ResultWord(v3);
    PC := 3657;
    D.Invoke(D.Target(2),15);
    Exit;
  B3657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (7));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    v7 := D.Words[D.Check(D.Frame^+4)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := v9 and (255);
    D.Words[D.Check(Int64(v6)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B3682, B3697, B3730, B3755, B3773, B3778, B3792, B3800, B3804;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3682: goto B3682;
      3697: goto B3697;
      3730: goto B3730;
      3755: goto B3755;
      3773: goto B3773;
      3778: goto B3778;
      3792: goto B3792;
      3800: goto B3800;
      3804: goto B3804;
    else D.Trap('invalid continuation') end;
  B3682:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v3);
    D.ResultWord(75);
    PC := 3697;
    D.Invoke(D.Target(5),4);
    Exit;
  B3697:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+7)];
    if v6=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+7)];
    if v7=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v7)+5)] := 0;
    v8 := D.Words[D.Check(D.Frame^+7)];
    if v8=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v8)+6)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    if v9=$7FFFFF80 then D.Trap('NIL');
    v10 := D.Check(Int64(v9)+71);
    D.ResultWord(v10);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 3730;
    D.Invoke(D.Target(2),11);
    Exit;
  B3730:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Check(Int64(v4)+31);
    v6 := SarLongInt(v5,5 and 31);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.ExternalWord(D.Target(6),5);
    v9 := LongInt(Int64(v7) * (v8));
    v10 := LongInt(Int64(v9) + (2));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 3755;
    D.Invoke(D.Target(1),1);
    Exit;
  B3755:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+20)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Token(0,17);
    D.Words[D.Check(Int64(v3)+19)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(10);
    PC := 3773;
    D.Invoke(D.Target(6),2);
    Exit;
  B3773:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 3778;
    D.Invoke(D.Target(6),1);
    Exit;
  B3778:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (1));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 3792;
    D.Invoke(D.Target(6),11);
    Exit;
  B3792:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 3800;
    D.Invoke(D.Target(10),1);
    Exit;
  B3800:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3804;
    D.Invoke(D.Target(1),6);
    Exit;
  B3804:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B3806, B3838, B3842, B3850, B3856, B3862, B3869;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3806: goto B3806;
      3838: goto B3838;
      3842: goto B3842;
      3850: goto B3850;
      3856: goto B3856;
      3862: goto B3862;
      3869: goto B3869;
    else D.Trap('invalid continuation') end;
  B3806:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v6 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Reserve(2);
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    D.Words[D.Check(Int64(v7)+0)] := 255;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 3838;
    D.Invoke(D.Target(7),4);
    Exit;
  B3838:
    D.Release(2);
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(3842); goto B3842 end;
  B3842:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(3862); goto B3862 end else begin D.Step(3850); goto B3850 end;
  B3850:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(3862); goto B3862 end else begin D.Step(3856); goto B3856 end;
  B3856:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(3842); goto B3842 end;
  B3862:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    PC := 3869;
    D.Invoke(D.Target(10),2);
    Exit;
  B3869:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B3870, B3876, B3877, B3890, B3897;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3870: goto B3870;
      3876: goto B3876;
      3877: goto B3877;
      3890: goto B3890;
      3897: goto B3897;
    else D.Trap('invalid continuation') end;
  B3870:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(3877); goto B3877 end else begin D.Step(3876); goto B3876 end;
  B3876:
    D.ReturnFrame();
    Exit;
  B3877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    D.Words[D.Check(Int64(v2)+20)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if v3=$7FFFFF80 then D.Trap('NIL');
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v4);
    PC := 3890;
    D.Invoke(D.Target(1),2);
    Exit;
  B3890:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(75);
    PC := 3897;
    D.Invoke(D.Target(5),5);
    Exit;
  B3897:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B3898, B3920;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      3898: goto B3898;
      3920: goto B3920;
    else D.Trap('invalid continuation') end;
  B3898:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Pool()+18;
    v5 := D.Reserve(2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 3920;
    D.Enter(11,D.Frame^);
    Exit;
  B3920:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B3923, B3932, B3942, B3945, B3954, B3957, B3963, B3965;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3923: goto B3923;
      3932: goto B3932;
      3942: goto B3942;
      3945: goto B3945;
      3954: goto B3954;
      3957: goto B3957;
      3963: goto B3963;
      3965: goto B3965;
    else D.Trap('invalid continuation') end;
  B3923:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(20);
    D.ResultWord(22);
    PC := 3932;
    D.Enter(10,D.Frame^);
    Exit;
  B3932:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := D.Pool()+21;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3942;
    D.Enter(11,D.Frame^);
    Exit;
  B3942:
    PC := 3945;
    D.Invoke(D.Target(4),4);
    Exit;
  B3945:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3954;
    D.Invoke(D.Target(4),2);
    Exit;
  B3954:
    PC := 3957;
    D.Invoke(D.Target(4),3);
    Exit;
  B3957:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(3942); goto B3942 end else begin D.Step(3963); goto B3963 end;
  B3963:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 3965;
    D.Enter(13,D.Frame^);
    Exit;
  B3965:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3966;
  begin
    case PC of
      3966: goto B3966;
    else D.Trap('invalid continuation') end;
  B3966:
    D.Words[D.Global(2)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..433: Routine15;
    434..765: Routine2;
    766..766: Routine3;
    772..1018: Routine4;
    1020..1371: Routine5;
    1372..1778: Routine8;
    1780..1928: Routine16;
    1929..2120: Routine1;
    2121..2675: Routine6;
    2676..3105: Routine7;
    3114..3584: Routine9;
    3585..3646: Routine17;
    3647..3657: Routine12;
    3682..3804: Routine10;
    3806..3869: Routine11;
    3870..3897: Routine13;
    3898..3920: Routine18;
    3923..3965: Routine14;
    3966..3966: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
