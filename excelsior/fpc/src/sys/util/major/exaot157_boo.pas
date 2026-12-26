unit ExAot157_boo;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/boo.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init157(var Image: TCodeModule);
procedure Run157(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init157(var Image: TCodeModule);
  const DataBytes: array[0..383] of Byte = (
    98,111,111,0,0,0,0,0,100,101,118,105,99,101,32,34,37,115,34,32,112,111,119,101,114,101,100,32,111,102,102,92,
    110,0,0,0,34,37,115,34,32,37,37,115,92,110,0,0,47,100,101,118,0,0,0,0,114,120,0,0,32,32,34,98,
    111,111,34,32,32,115,121,115,116,101,109,32,98,111,111,116,115,116,114,97,112,32,117,116,105,108,105,116,121,32,112,114,
    111,103,114,97,109,32,32,32,32,40,99,41,32,75,82,79,78,79,83,92,110,0,0,0,114,117,110,92,110,0,0,0,
    32,32,32,98,111,111,32,100,101,118,105,99,101,95,110,97,109,101,92,110,0,0,0,0,32,32,32,98,111,111,32,115,
    121,115,116,101,109,95,110,97,109,101,92,110,0,0,0,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,76,101,111,112,111,108,100,
    44,32,68,101,99,32,50,49,32,56,57,92,110,0,0,0,114,0,0,0,111,112,101,110,40,34,37,115,34,41,61,37,
    37,115,92,110,0,0,0,0,34,37,115,34,32,110,111,110,101,32,98,111,111,116,97,98,108,101,32,102,105,108,101,92,
    110,0,0,0,114,101,97,100,40,34,37,115,34,44,37,100,41,61,37,37,115,0,0,0,66,111,111,116,115,116,114,97,
    112,32,102,114,111,109,32,34,37,115,34,59,32,97,114,101,32,121,111,117,32,115,117,114,101,63,32,0,37,99,92,110,
    0,0,0,0,12,2,0,0,28,0,0,0,95,1,0,0,134,0,0,0,189,0,0,0,43,1,0,0,213,1,0,0);

  begin with Image do begin
    Name := 'boo'; Path := Name+'.pas';
    Pool := 89; Procs := 7; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 21; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 58;
    Imports[1].Target := 40;
    Imports[2].Target := 43;
    Imports[3].Target := 45;
    Imports[4].Target := 6;
    Imports[5].Target := 41;
    Imports[6].Target := 7;
    Imports[7].Target := 37;
    Imports[8].Target := 55;
    Imports[9].Target := 56;
    Imports[10].Target := 36;
  end end;

procedure Run157(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28, B133;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43: LongInt;
  begin
    case PC of
      28: goto B28;
      133: goto B133;
    else D.Trap('invalid continuation') end;
  B28:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := LongInt(Int64(v5) - (256));
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (8));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (10));
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+3)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+2)] := 0;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v14)+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Check(Int64(v17)+20);
    D.Words[D.Check(Int64(v16)+4)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v19)+6)] := 0;
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := D.Words[D.Check(D.Frame^+7)];
    v23 := LongInt(Int64(v22) + (9));
    D.Words[D.Check(Int64(v21)+0)] := v23;
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+4)];
    D.Words[D.Check(D.Frame^+7)] := v25;
    v26 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v26)],1);
    v27 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v27)+0)] := 5;
    v28 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v28)],1);
    v29 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v29)+0)] := 0;
    v30 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v30)],1);
    v31 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v31)+0)] := 1;
    v32 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v32)],1);
    v33 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v33)+0)] := 0;
    v34 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v34)],1);
    v35 := D.Words[D.Check(D.Frame^+7)];
    v36 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v35)+0)] := v36;
    v37 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v37)],1);
    v38 := D.Words[D.Check(D.Frame^+7)];
    v39 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v38)+0)] := v39;
    v40 := D.Words[D.Check(D.Frame^+6)];
    v41 := D.Words[D.Check(Int64(v40)+0)];
    v42 := D.Words[D.Check(Int64(v41)+0)];
    D.Words[D.Check(D.Frame^+7)] := v42;
    D.Words[D.Check(Int64(v42)+0)] := 8488384;
    v43 := D.Check(D.Frame^+6);
    D.ResultWord(v43);
    D.ResultWord(v43);
    PC := 133;
    D.TransferProcess();
    Exit;
  B133:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B134, B141, B163, B170, B188;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      134: goto B134;
      141: goto B141;
      163: goto B163;
      170: goto B170;
      188: goto B188;
    else D.Trap('invalid continuation') end;
  B134:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := Ord(v2 <= 63);
    if v3=0 then begin D.Step(188); goto B188 end else begin D.Step(141); goto B141 end;
  B141:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if (v6<0) or (v6>63) then D.Trap('range');
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := D.Pool()+1;
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(31);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 163;
    D.Invoke(D.Target(1),46);
    Exit;
  B163:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(188); goto B188 end else begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    D.ForwardWords(v6,v8,8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (8));
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(188); goto B188 end;
  B188:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B189, B203, B213, B217, B230, B235, B256, B260, B287, B289, B298;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      189: goto B189;
      203: goto B203;
      213: goto B213;
      217: goto B217;
      230: goto B230;
      235: goto B235;
      256: goto B256;
      260: goto B260;
      287: goto B287;
      289: goto B289;
      298: goto B298;
    else D.Trap('invalid continuation') end;
  B189:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(298); goto B298 end else begin D.Step(203); goto B203 end;
  B203:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    PC := 213;
    D.Invoke(D.Target(1),22);
    Exit;
  B213:
    v1 := D.Argument();
    v2 := v1 and (4);
    if v2=0 then begin D.Step(289); goto B289 end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(13);
    PC := 230;
    D.Invoke(D.Target(1),69);
    Exit;
  B230:
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(260); goto B260 end else begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 256;
    D.Invoke(D.Target(6),12);
    Exit;
  B256:
    D.Release(1);
    begin D.Step(289); goto B289 end;
  B260:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Pool()+9;
    v5 := D.Reserve(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(10);
    D.SaveValues();
    D.Store(v5);
    v6 := D.Take();
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>63) then D.Trap('range');
    v10 := LongInt(Cardinal(v9) shl (3 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(Int64(v6)+0)] := v11;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 287;
    D.Invoke(D.Target(6),13);
    Exit;
  B287:
    D.Release(1);
    begin D.Step(289); goto B289 end;
  B289:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(203); goto B203 end else begin D.Step(298); goto B298 end;
  B298:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B299, B313, B323, B328, B341, B350;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      299: goto B299;
      313: goto B313;
      323: goto B323;
      328: goto B328;
      341: goto B341;
      350: goto B350;
    else D.Trap('invalid continuation') end;
  B299:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(350); goto B350 end else begin D.Step(313); goto B313 end;
  B313:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    PC := 323;
    D.Invoke(D.Target(1),22);
    Exit;
  B323:
    v1 := D.Argument();
    v2 := v1 and (4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(341); goto B341 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(13);
    PC := 341;
    D.Invoke(D.Target(1),69);
    Exit;
  B341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(313); goto B313 end else begin D.Step(350); goto B350 end;
  B350:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B351, B399, B406, B411, B422, B424, B430, B439, B441, B443, B448, B449, B451, B455, B461, B462, B463, B468;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      351: goto B351;
      399: goto B399;
      406: goto B406;
      411: goto B411;
      422: goto B422;
      424: goto B424;
      430: goto B430;
      439: goto B439;
      441: goto B441;
      443: goto B443;
      448: goto B448;
      449: goto B449;
      451: goto B451;
      455: goto B455;
      461: goto B461;
      462: goto B462;
      463: goto B463;
      468: goto B468;
    else D.Trap('invalid continuation') end;
  B351:
    D.Reserve(8);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(512);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 10;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+4)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Check(D.Frame^+6);
    v10 := D.Pool()+12;
    v11 := D.Pool()+14;
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(4);
    D.ResultWord(v11);
    D.ResultWord(2);
    PC := 399;
    D.Invoke(D.Target(1),1);
    Exit;
  B399:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 406;
    D.Invoke(D.Target(1),64);
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 411;
    D.Invoke(D.Target(1),64);
    Exit;
  B411:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 422;
    D.Invoke(D.Target(1),65);
    Exit;
  B422:
    v1 := D.Argument();
    if v1=0 then begin D.Step(430); goto B430 end else begin D.Step(424); goto B424 end;
  B424:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(443); goto B443 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    PC := 439;
    D.Invoke(D.Target(1),65);
    Exit;
  B439:
    v1 := D.Argument();
    if v1=0 then begin D.Step(451); goto B451 end else begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(443); goto B443 end;
  B443:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (4);
    if v2=0 then begin D.Step(411); goto B411 end else begin D.Step(448); goto B448 end;
  B448:
    PC := 449;
    D.Enter(3,D.Frame^);
    Exit;
  B449:
    begin D.Step(411); goto B411 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 455;
    D.Invoke(D.Target(1),67);
    Exit;
  B455:
    v1 := D.ExternalWord(D.Target(1),3);
    D.ResultWord(v1);
    PC := 461;
    D.Invoke(D.Target(1),67);
    Exit;
  B461:
    PC := 462;
    D.Enter(4,D.Frame^);
    Exit;
  B462:
    PC := 463;
    D.Enter(5,D.Frame^);
    Exit;
  B463:
    D.ResultWord(1);
    D.ResultWord(3);
    PC := 468;
    D.Invoke(D.Target(9),7);
    Exit;
  B468:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B469, B480, B490, B501, B512, B523;
  var v1, v2: LongInt;
  begin
    case PC of
      469: goto B469;
      480: goto B480;
      490: goto B490;
      501: goto B501;
      512: goto B512;
      523: goto B523;
    else D.Trap('invalid continuation') end;
  B469:
    v1 := D.Pool()+15;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(57);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 480;
    D.Invoke(D.Target(6),12);
    Exit;
  B480:
    v1 := D.Pool()+30;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 490;
    D.Invoke(D.Target(6),12);
    Exit;
  B490:
    v1 := D.Pool()+32;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 501;
    D.Invoke(D.Target(6),12);
    Exit;
  B501:
    v1 := D.Pool()+38;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 512;
    D.Invoke(D.Target(6),12);
    Exit;
  B512:
    v1 := D.Pool()+44;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(61);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 523;
    D.Invoke(D.Target(6),12);
    Exit;
  B523:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B524, B540, B547, B549, B550, B553, B577, B583, B614, B622, B629, B633, B657, B664, B670, B674, B680, B684, B685, B704, B717, B723, B757, B765, B769, B793, B800, B812, B823, B830, B832, B841, B844, B845, B858, B865;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      524: goto B524;
      540: goto B540;
      547: goto B547;
      549: goto B549;
      550: goto B550;
      553: goto B553;
      577: goto B577;
      583: goto B583;
      614: goto B614;
      622: goto B622;
      629: goto B629;
      633: goto B633;
      657: goto B657;
      664: goto B664;
      670: goto B670;
      674: goto B674;
      680: goto B680;
      684: goto B684;
      685: goto B685;
      704: goto B704;
      717: goto B717;
      723: goto B723;
      757: goto B757;
      765: goto B765;
      769: goto B769;
      793: goto B793;
      800: goto B800;
      812: goto B812;
      823: goto B823;
      830: goto B830;
      832: goto B832;
      841: goto B841;
      844: goto B844;
      845: goto B845;
      858: goto B858;
      865: goto B865;
    else D.Trap('invalid continuation') end;
  B524:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    v2 := D.ExternalWord(D.Target(8),3);
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(547); goto B547 end end else begin D.Step(540); goto B540 end;
  B540:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 547;
    D.Invoke(D.Target(8),3);
    Exit;
  B547:
    v1 := D.Argument();
    if v1=0 then begin D.Step(553); goto B553 end else begin D.Step(549); goto B549 end;
  B549:
    PC := 550;
    D.Enter(6,D.Frame^);
    Exit;
  B550:
    D.Finished^ := True;
    Exit;
  B553:
    v1 := D.Global(4);
    v2 := D.ExternalWord(D.Target(8),2);
    v3 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Pool()+60;
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 577;
    D.Invoke(D.Target(1),1);
    Exit;
  B577:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(622); goto B622 end else begin D.Step(583); goto B583 end;
  B583:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+61;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(8),2);
    v6 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := LongInt(Int64(0) + (0));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v9;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 614;
    D.Invoke(D.Target(5),7);
    Exit;
  B614:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B622:
    D.ResultWord(26);
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 629;
    D.Invoke(D.Target(1),22);
    Exit;
  B629:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    if v4=0 then begin D.Step(664); goto B664 end else begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Pool()+66;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),2);
    v4 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 657;
    D.Invoke(D.Target(5),5);
    Exit;
  B657:
    D.Release(1);
    D.ResultWord(142);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B664:
    D.ResultWord(4);
    D.SaveValues();
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 670;
    D.Invoke(D.Target(1),22);
    Exit;
  B670:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    if v4=0 then begin D.Step(680); goto B680 end else begin D.Step(674); goto B674 end;
  B674:
    D.Words[D.Global(8)] := 4096;
    begin D.Step(685); goto B685 end;
  B680:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 684;
    D.Invoke(D.Target(1),18);
    Exit;
  B684:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    begin D.Step(685); goto B685 end;
  B685:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(8)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := LongInt(Int64(v5) + (1024));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 704;
    D.Invoke(D.Target(4),3);
    Exit;
  B704:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 717;
    D.Invoke(D.Target(1),34);
    Exit;
  B717:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(765); goto B765 end else begin D.Step(723); goto B723 end;
  B723:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+73;
    v3 := D.Reserve(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(8),2);
    v6 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := LongInt(Int64(0) + (0));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v4)+1)] := v10;
    D.RestoreValues(v4);
    D.ResultWord(1);
    PC := 757;
    D.Invoke(D.Target(5),7);
    Exit;
  B757:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B765:
    D.ResultWord(1);
    PC := 769;
    D.Invoke(D.Target(7),7);
    Exit;
  B769:
    v1 := D.Pool()+78;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),2);
    v4 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 793;
    D.Invoke(D.Target(5),5);
    Exit;
  B793:
    D.Release(1);
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 800;
    D.Invoke(D.Target(7),1);
    Exit;
  B800:
    v1 := D.Pool()+87;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 812;
    D.Invoke(D.Target(5),5);
    Exit;
  B812:
    D.Release(1);
    v1 := D.Words[D.Global(7)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 89);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(830); goto B830 end end else begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 78);
    D.ResultWord(v3);
    begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Argument();
    if v1=0 then begin D.Step(765); goto B765 end else begin D.Step(832); goto B832 end;
  B832:
    v1 := D.Words[D.Global(7)];
    v2 := v1 and not (32);
    v3 := Ord(v2 <> 89);
    if v3=0 then begin D.Step(844); goto B844 end else begin D.Step(841); goto B841 end;
  B841:
    D.Finished^ := True;
    Exit;
  B844:
    PC := 845;
    D.Enter(2,D.Frame^);
    Exit;
  B845:
    D.Mask^ := 0;
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(Int64(v1)+136);
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(5)];
    D.ResultWord(513);
    D.ResultWord(v3);
    PC := 858;
    D.Invoke(D.Target(10),1);
    Exit;
  B858:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 865;
    D.Enter(1,D.Frame^);
    Exit;
  B865:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..133: Routine1;
    134..188: Routine3;
    189..298: Routine4;
    299..350: Routine5;
    351..468: Routine2;
    469..523: Routine6;
    524..865: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
