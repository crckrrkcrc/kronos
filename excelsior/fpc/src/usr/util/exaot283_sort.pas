unit ExAot283_sort;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from util/sort.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init283(var Image: TCodeModule);
procedure Run283(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init283(var Image: TCodeModule);
  const DataBytes: array[0..391] of Byte = (
    115,111,114,116,0,0,0,0,114,0,0,0,37,46,46,42,115,0,0,0,32,32,34,115,111,114,116,34,32,32,102,105,
    108,101,32,115,111,114,116,105,110,103,32,117,116,105,108,105,116,121,32,112,114,111,103,114,97,109,32,40,99,41,32,75,
    82,79,78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,32,115,111,114,116,32,91,45,104,97,65,93,32,91,43,
    104,93,32,102,105,108,101,95,110,97,109,101,92,110,0,0,119,114,105,116,101,115,32,115,111,114,116,101,100,32,102,105,
    108,101,32,116,111,32,115,116,97,110,100,97,114,100,32,111,117,116,112,117,116,92,110,32,32,32,32,45,97,32,32,32,
    108,101,120,105,99,97,108,32,111,114,100,101,114,32,115,111,114,116,105,110,103,92,110,32,32,32,32,45,65,32,32,32,
    108,101,120,105,99,97,108,32,111,114,100,101,114,32,115,111,114,116,105,110,103,59,92,110,32,32,32,32,32,32,32,32,
    32,115,109,97,108,108,32,97,110,100,32,99,97,112,105,116,97,108,32,108,101,116,116,101,114,115,32,97,114,101,32,101,
    113,117,97,108,92,110,32,32,32,32,43,104,32,32,32,104,101,97,112,32,32,115,111,114,116,105,110,103,92,110,32,32,
    32,101,108,115,101,32,32,113,117,105,99,107,32,115,111,114,116,105,110,103,92,110,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,78,101,100,44,32,68,101,
    99,32,49,51,32,57,48,92,110,0,0,0,37,115,92,110,0,0,0,0,64,1,0,0,20,0,0,0,51,0,0,0,
    100,0,0,0,41,1,0,0);

  begin with Image do begin
    Name := 'sort'; Path := Name+'.pas';
    Pool := 93; Procs := 5; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 37;
    Imports[2].Target := 75;
    Imports[3].Target := 41;
    Imports[4].Target := 36;
    Imports[5].Target := 34;
  end end;

procedure Run283(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B20, B50;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      20: goto B20;
      50: goto B50;
    else D.Trap('invalid continuation') end;
  B20:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(4)];
    D.Store(v4);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(3)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Int64(v6) + (v6));
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(Int64(v9)+1)];
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Global(3)];
    if (v13<0) or (v13>v14) then D.Trap('range');
    v15 := LongInt(Int64(v13) + (v13));
    v16 := LongInt(Int64(v12) + (v15));
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(Int64(v16)+1)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 50;
    D.IndirectCall();
    Exit;
  B50:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B51;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      51: goto B51;
    else D.Trap('invalid continuation') end;
  B51:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Check(D.Frame^+7);
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Global(3)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v7));
    v10 := LongInt(Int64(v6) + (v9));
    D.ForwardWords(v5,v10,2);
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Global(3)];
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Int64(v12) + (v12));
    v15 := LongInt(Int64(v11) + (v14));
    v16 := D.Words[D.Global(2)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Global(3)];
    if (v17<0) or (v17>v18) then D.Trap('range');
    v19 := LongInt(Int64(v17) + (v17));
    v20 := LongInt(Int64(v16) + (v19));
    D.ForwardWords(v15,v20,2);
    v21 := D.Words[D.Global(2)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Global(3)];
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := LongInt(Int64(v22) + (v22));
    v25 := LongInt(Int64(v21) + (v24));
    v26 := D.Check(D.Frame^+7);
    D.ForwardWords(v25,v26,2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B100, B121, B127, B131, B139, B145, B149, B162, B170, B177, B189, B194, B207, B228, B237, B275, B282, B287, B296;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      100: goto B100;
      121: goto B121;
      127: goto B127;
      131: goto B131;
      139: goto B139;
      145: goto B145;
      149: goto B149;
      162: goto B162;
      170: goto B170;
      177: goto B177;
      189: goto B189;
      194: goto B194;
      207: goto B207;
      228: goto B228;
      237: goto B237;
      275: goto B275;
      282: goto B282;
      287: goto B287;
      296: goto B296;
    else D.Trap('invalid continuation') end;
  B100:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Check(D.Frame^+8);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    PC := 121;
    D.Invoke(D.Target(2),1);
    Exit;
  B121:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(131); goto B131 end else begin D.Step(127); goto B127 end;
  B127:
    v1 := D.ExternalWord(D.Target(2),9);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B131:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 139;
    D.Invoke(D.Target(2),28);
    Exit;
  B139:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(149); goto B149 end else begin D.Step(145); goto B145 end;
  B145:
    v1 := D.ExternalWord(D.Target(2),9);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B149:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(162); goto B162 end;
  B162:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(0);
    PC := 170;
    D.Invoke(D.Target(2),38);
    Exit;
  B170:
    v1 := D.ExternalWord(D.Target(2),7);
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(282); goto B282 end else begin D.Step(177); goto B177 end;
  B177:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(32);
    PC := 189;
    D.Invoke(D.Target(1),12);
    Exit;
  B189:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(207); goto B207 end else begin D.Step(194); goto B194 end;
  B194:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Check(Int64(v4)+100);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(8);
    PC := 207;
    D.Invoke(D.Target(5),3);
    Exit;
  B207:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(255);
    PC := 228;
    D.Invoke(D.Target(1),1);
    Exit;
  B228:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 237;
    D.Invoke(D.Target(5),3);
    Exit;
  B237:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(3)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v9);
    D.Words[D.Check(Int64(v2)+1)] := v8;
    v10 := D.Take();
    D.Words[D.Check(Int64(v2)+0)] := v10;
    v11 := D.Pool()+3;
    D.ResultWord(v11);
    D.ResultWord(5);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v12)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+1)] := v14;
    D.RestoreValues(v12);
    D.ResultWord(1);
    PC := 275;
    D.Invoke(D.Target(1),4);
    Exit;
  B275:
    D.Release(4);
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(162); goto B162 end;
  B282:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 287;
    D.Invoke(D.Target(2),3);
    Exit;
  B287:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 296;
    D.Invoke(D.Target(5),3);
    Exit;
  B296:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B297, B308, B319;
  var v1, v2: LongInt;
  begin
    case PC of
      297: goto B297;
      308: goto B308;
      319: goto B319;
    else D.Trap('invalid continuation') end;
  B297:
    v1 := D.Pool()+5;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(90);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 308;
    D.Invoke(D.Target(3),12);
    Exit;
  B308:
    v1 := D.Pool()+28;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(249);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 319;
    D.Invoke(D.Target(3),12);
    Exit;
  B319:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B320, B332, B334, B340, B342, B343, B346, B353, B355, B361, B368, B370, B376, B380, B384, B400, B407, B409, B422, B424, B437, B446, B465, B476;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      320: goto B320;
      332: goto B332;
      334: goto B334;
      340: goto B340;
      342: goto B342;
      343: goto B343;
      346: goto B346;
      353: goto B353;
      355: goto B355;
      361: goto B361;
      368: goto B368;
      370: goto B370;
      376: goto B376;
      380: goto B380;
      384: goto B384;
      400: goto B400;
      407: goto B407;
      409: goto B409;
      422: goto B422;
      424: goto B424;
      437: goto B437;
      446: goto B446;
      465: goto B465;
      476: goto B476;
    else D.Trap('invalid continuation') end;
  B320:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 332;
    D.Invoke(D.Target(6),3);
    Exit;
  B332:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(340); goto B340 end end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := LongInt(Int64(v1) + (1));
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(340); goto B340 end;
  B340:
    v1 := D.Argument();
    if v1=0 then begin D.Step(346); goto B346 end else begin D.Step(342); goto B342 end;
  B342:
    PC := 343;
    D.Enter(4,D.Frame^);
    Exit;
  B343:
    D.Finished^ := True;
    Exit;
  B346:
    D.ResultWord(45);
    D.ResultWord(65);
    PC := 353;
    D.Invoke(D.Target(6),3);
    Exit;
  B353:
    v1 := D.Argument();
    if v1=0 then begin D.Step(361); goto B361 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Token(4,7);
    D.Words[D.Global(4)] := v1;
    begin D.Step(380); goto B380 end;
  B361:
    D.ResultWord(45);
    D.ResultWord(97);
    PC := 368;
    D.Invoke(D.Target(6),3);
    Exit;
  B368:
    v1 := D.Argument();
    if v1=0 then begin D.Step(376); goto B376 end else begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Token(4,6);
    D.Words[D.Global(4)] := v1;
    begin D.Step(380); goto B380 end;
  B376:
    v1 := D.Token(4,5);
    D.Words[D.Global(4)] := v1;
    begin D.Step(380); goto B380 end;
  B380:
    D.ResultWord(1);
    PC := 384;
    D.Invoke(D.Target(2),29);
    Exit;
  B384:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 400;
    D.Enter(3,D.Frame^);
    Exit;
  B400:
    D.ResultWord(43);
    D.ResultWord(104);
    PC := 407;
    D.Invoke(D.Target(6),3);
    Exit;
  B407:
    v1 := D.Argument();
    if v1=0 then begin D.Step(424); goto B424 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,1);
    v4 := D.Token(0,2);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 422;
    D.Invoke(D.Target(4),2);
    Exit;
  B422:
    begin D.Step(437); goto B437 end;
  B424:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,1);
    v4 := D.Token(0,2);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 437;
    D.Invoke(D.Target(4),1);
    Exit;
  B437:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Global(6)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(476); goto B476 end else begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Pool()+91;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(3)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 465;
    D.Invoke(D.Target(3),12);
    Exit;
  B465:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(446); goto B446 end else begin D.Step(476); goto B476 end;
  B476:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    20..50: Routine1;
    51..51: Routine2;
    100..296: Routine3;
    297..319: Routine4;
    320..476: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
