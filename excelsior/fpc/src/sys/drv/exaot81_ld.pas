unit ExAot81_LD;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv/LD.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init81(var Image: TCodeModule);
procedure Run81(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init81(var Image: TCodeModule);
  const DataBytes: array[0..115] of Byte = (
    76,68,0,0,236,0,0,0,232,0,0,0,232,0,0,0,139,0,0,0,182,0,0,0,232,0,0,0,232,0,0,0,
    232,0,0,0,225,0,0,0,228,0,0,0,236,0,0,0,236,0,0,0,232,0,0,0,236,0,0,0,236,0,0,0,
    115,0,0,0,114,119,0,0,114,119,0,0,114,119,0,0,0,0,0,0,56,2,0,0,32,0,0,0,77,0,0,0,
    116,0,0,0,248,0,0,0,237,0,0,0,214,1,0,0,31,2,0,0);

  begin with Image do begin
    Name := 'LD'; Path := Name+'.pas';
    Pool := 21; Procs := 8; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 36;
    Imports[1].Target := 45;
    Imports[2].Target := 46;
    Imports[3].Target := 50;
    Imports[4].Target := 0;
    Imports[5].Target := 56;
    Imports[6].Target := 58;
  end end;

procedure Run81(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B32;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      32: goto B32;
    else D.Trap('invalid continuation') end;
  B32:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := 5;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+5)] := 9;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+6)] := 512;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+9)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(2)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(Int64(v6)+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v11)+11)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := -(1);
    D.Words[D.Check(Int64(v13)+8)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := -(1);
    D.Words[D.Check(Int64(v15)+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := -(1);
    D.Words[D.Check(Int64(v17)+13)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Global(2)];
    v21 := D.Words[D.Global(3)];
    v22 := LongInt(Int64(v20) - (v21));
    D.Words[D.Check(Int64(v19)+4)] := v22;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B77, B91, B95, B100, B106, B112, B115;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      77: goto B77;
      91: goto B91;
      95: goto B95;
      100: goto B100;
      106: goto B106;
      112: goto B112;
      115: goto B115;
    else D.Trap('invalid continuation') end;
  B77:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Cardinal(v3) shl (9 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(4)];
    D.ResultWord(v5);
    PC := 91;
    D.Invoke(D.Target(7),18);
    Exit;
  B91:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(112); goto B112 end else begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 100;
    D.Invoke(D.Target(7),21);
    Exit;
  B100:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(112); goto B112 end else begin D.Step(106); goto B106 end;
  B106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Global(3)] := v2;
    begin D.Step(115); goto B115 end;
  B115:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B116, B135, B138, B139, B148, B154, B160, B170, B176, B182, B191, B197, B203, B213, B219, B225, B227, B228, B230, B231, B232, B236;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      116: goto B116;
      135: goto B135;
      138: goto B138;
      139: goto B139;
      148: goto B148;
      154: goto B154;
      160: goto B160;
      170: goto B170;
      176: goto B176;
      182: goto B182;
      191: goto B191;
      197: goto B197;
      203: goto B203;
      213: goto B213;
      219: goto B219;
      225: goto B225;
      227: goto B227;
      228: goto B228;
      230: goto B230;
      231: goto B231;
      232: goto B232;
      236: goto B236;
    else D.Trap('invalid continuation') end;
  B116:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((v5>=0) and (v5<=14));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(231); goto B231 end else begin D.Step(135); goto B135 end;
  B135:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B138:
    D.ReturnFrame();
    Exit;
  B139:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Cardinal(v3) shl (9 and 31));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 148;
    D.Invoke(D.Target(7),16);
    Exit;
  B148:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(160); goto B160 end else begin D.Step(154); goto B154 end;
  B154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B160:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Cardinal(v5) shl (9 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 170;
    D.Invoke(D.Target(7),30);
    Exit;
  B170:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(236); goto B236 end else begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B182:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Cardinal(v3) shl (9 and 31));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 191;
    D.Invoke(D.Target(7),16);
    Exit;
  B191:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(203); goto B203 end else begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B203:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Cardinal(v5) shl (9 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 213;
    D.Invoke(D.Target(7),31);
    Exit;
  B213:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(236); goto B236 end else begin D.Step(219); goto B219 end;
  B219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 227;
    D.Enter(1,D.Frame^);
    Exit;
  B227:
    D.ReturnFrame();
    Exit;
  B228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 230;
    D.Enter(2,D.Frame^);
    Exit;
  B230:
    D.ReturnFrame();
    Exit;
  B231:
    v1 := D.Argument();
    begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    begin D.Step(236); goto B236 end;
  B236:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B237, B242, B243, B247;
  var v1: LongInt;
  begin
    case PC of
      237: goto B237;
      242: goto B242;
      243: goto B243;
      247: goto B247;
    else D.Trap('invalid continuation') end;
  B237:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(243); goto B243 end else begin D.Step(242); goto B242 end;
  B242:
    D.ReturnFrame();
    Exit;
  B243:
    v1 := D.ExternalWord(D.Target(7),9);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B247:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B248, B260, B264, B280, B284, B291, B293, B302, B305, B309, B314, B318, B356, B359, B367, B368, B376, B377, B400, B401, B403, B427, B428, B436, B437, B445, B446, B456, B460, B463;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      248: goto B248;
      260: goto B260;
      264: goto B264;
      280: goto B280;
      284: goto B284;
      291: goto B291;
      293: goto B293;
      302: goto B302;
      305: goto B305;
      309: goto B309;
      314: goto B314;
      318: goto B318;
      356: goto B356;
      359: goto B359;
      367: goto B367;
      368: goto B368;
      376: goto B376;
      377: goto B377;
      400: goto B400;
      401: goto B401;
      403: goto B403;
      427: goto B427;
      428: goto B428;
      436: goto B436;
      437: goto B437;
      445: goto B445;
      446: goto B446;
      456: goto B456;
      460: goto B460;
      463: goto B463;
    else D.Trap('invalid continuation') end;
  B248:
    D.Reserve(1);
    v1 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(6),3);
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(264); goto B264 end else begin D.Step(260); goto B260 end;
  B260:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B264:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 > 7);
    if v6=0 then begin D.Step(284); goto B284 end else begin D.Step(280); goto B280 end;
  B280:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B284:
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 291;
    D.Invoke(D.Target(6),3);
    Exit;
  B291:
    v1 := D.Argument();
    if v1=0 then begin D.Step(403); goto B403 end else begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Pool()+16;
    v2 := D.Global(2);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 302;
    D.Invoke(D.Target(6),5);
    Exit;
  B302:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(309); goto B309 end else begin D.Step(305); goto B305 end;
  B305:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B309:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 < 6);
    if v2=0 then begin D.Step(318); goto B318 end else begin D.Step(314); goto B314 end;
  B314:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 4544579;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Global(4);
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(6),2);
    v6 := D.ExternalWord(D.Target(6),3);
    if (1<0) or (1>v6) then D.Trap('range');
    v7 := LongInt(Int64(1) + (1));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v8)+1)];
    v11 := D.Pool()+17;
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(2);
    D.ResultWord(4124);
    PC := 356;
    D.Invoke(D.Target(7),2);
    Exit;
  B356:
    D.Release(1);
    PC := 359;
    D.Enter(5,D.Frame^);
    Exit;
  B359:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(4096);
    D.ResultWord(0);
    PC := 367;
    D.Invoke(D.Target(7),16);
    Exit;
  B367:
    PC := 368;
    D.Enter(5,D.Frame^);
    Exit;
  B368:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(28);
    PC := 376;
    D.Invoke(D.Target(7),35);
    Exit;
  B376:
    PC := 377;
    D.Enter(5,D.Frame^);
    Exit;
  B377:
    v1 := D.Words[D.Global(4)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.ExternalWord(D.Target(6),3);
    if (1<0) or (1>v3) then D.Trap('range');
    v4 := LongInt(Int64(1) + (1));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2);
    PC := 400;
    D.Invoke(D.Target(7),6);
    Exit;
  B400:
    PC := 401;
    D.Enter(5,D.Frame^);
    Exit;
  B401:
    begin D.Step(463); goto B463 end;
  B403:
    v1 := D.Global(4);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.ExternalWord(D.Target(6),3);
    if (1<0) or (1>v3) then D.Trap('range');
    v4 := LongInt(Int64(1) + (1));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2);
    PC := 427;
    D.Invoke(D.Target(7),1);
    Exit;
  B427:
    PC := 428;
    D.Enter(5,D.Frame^);
    Exit;
  B428:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(4096);
    D.ResultWord(0);
    PC := 436;
    D.Invoke(D.Target(7),16);
    Exit;
  B436:
    PC := 437;
    D.Enter(5,D.Frame^);
    Exit;
  B437:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(28);
    PC := 445;
    D.Invoke(D.Target(7),34);
    Exit;
  B445:
    PC := 446;
    D.Enter(5,D.Frame^);
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 4544579);
    if v3=0 then begin D.Step(460); goto B460 end else begin D.Step(456); goto B456 end;
  B456:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    v3 := SarLongInt(v2,9 and 31);
    D.Words[D.Global(2)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B470, B507, B513, B515, B540;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      470: goto B470;
      507: goto B507;
      513: goto B513;
      515: goto B515;
      540: goto B540;
    else D.Trap('invalid continuation') end;
  B470:
    D.Reserve(1);
    v1 := D.Reserve(2);
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := D.ExternalWord(D.Target(6),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v7);
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v8 := D.Take();
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Pool()+20;
    v10 := D.Token(0,3);
    D.ResultWord(v9);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(64);
    D.ResultWord(v10);
    PC := 507;
    D.Invoke(D.Target(4),33);
    Exit;
  B507:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(515); goto B515 end else begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B515:
    v1 := D.ExternalWord(D.Target(5),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.ExternalWord(D.Target(6),2);
    v4 := D.ExternalWord(D.Target(6),3);
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := LongInt(Int64(0) + (0));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 540;
    D.Invoke(D.Target(5),4);
    Exit;
  B540:
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B543, B561, B567;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      543: goto B543;
      561: goto B561;
      567: goto B567;
    else D.Trap('invalid continuation') end;
  B543:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := D.ExternalWord(D.Target(6),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 561;
    D.Invoke(D.Target(4),34);
    Exit;
  B561:
    v1 := D.Argument();
    v2 := D.Global(4);
    D.ResultWord(v2);
    PC := 567;
    D.Invoke(D.Target(7),3);
    Exit;
  B567:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B568, B571, B577, B578, B581, B584, B589;
  var v1: LongInt;
  begin
    case PC of
      568: goto B568;
      571: goto B571;
      577: goto B577;
      578: goto B578;
      581: goto B581;
      584: goto B584;
      589: goto B589;
    else D.Trap('invalid continuation') end;
  B568:
    D.Words[D.Global(4)] := 2147483520;
    PC := 571;
    D.Enter(4,D.Frame^);
    Exit;
  B571:
    v1 := D.Token(0,7);
    D.ResultWord(v1);
    PC := 577;
    D.Invoke(D.Target(5),6);
    Exit;
  B577:
    PC := 578;
    D.Enter(6,D.Frame^);
    Exit;
  B578:
    PC := 581;
    D.Invoke(D.Target(5),8);
    Exit;
  B581:
    PC := 584;
    D.Invoke(D.Target(3),1);
    Exit;
  B584:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 589;
    D.Invoke(D.Target(3),9);
    Exit;
  B589:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    32..32: Routine1;
    77..115: Routine2;
    116..236: Routine3;
    237..247: Routine5;
    248..463: Routine4;
    470..540: Routine6;
    543..567: Routine7;
    568..589: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
