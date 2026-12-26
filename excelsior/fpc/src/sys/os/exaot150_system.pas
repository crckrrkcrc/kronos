unit ExAot150_system;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from os/system.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init150(var Image: TCodeModule);
procedure Run150(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init150(var Image: TCodeModule);
  const DataBytes: array[0..171] of Byte = (
    115,121,115,116,101,109,0,0,99,111,100,101,32,102,105,108,101,32,97,98,115,101,110,116,58,32,34,37,115,34,92,110,
    0,0,0,0,99,114,101,97,116,101,40,34,37,115,34,41,0,0,0,0,108,111,97,100,40,34,37,115,34,41,32,61,
    62,32,37,115,0,0,0,0,65,82,71,83,0,0,0,0,112,117,116,95,101,110,118,40,34,37,115,34,41,0,0,0,
    78,65,77,69,0,0,0,0,112,117,116,95,101,110,118,40,34,37,115,34,41,0,0,0,114,117,110,40,34,37,115,34,
    41,0,0,0,37,115,58,32,37,104,92,110,0,0,0,0,26,2,0,0,28,0,0,0,70,0,0,0,101,1,0,0,
    199,1,0,0,221,1,0,0,220,1,0,0);

  begin with Image do begin
    Name := 'system'; Path := Name+'.pas';
    Pool := 36; Procs := 7; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 14; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 58;
    Imports[1].Target := 50;
    Imports[2].Target := 48;
    Imports[3].Target := 1;
    Imports[4].Target := 0;
    Imports[5].Target := 35;
    Imports[6].Target := 34;
    Imports[7].Target := 56;
    Imports[8].Target := 59;
    Imports[9].Target := 54;
    Imports[10].Target := 55;
  end end;

procedure Run150(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28, B38, B47, B62, B65, B68;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      28: goto B28;
      38: goto B38;
      47: goto B47;
      62: goto B62;
      65: goto B65;
      68: goto B68;
    else D.Trap('invalid continuation') end;
  B28:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 38;
    D.Invoke(D.Target(8),1);
    Exit;
  B38:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(68); goto B68 end else begin D.Step(47); goto B47 end;
  B47:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(7),14);
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 62;
    D.IndirectCall();
    Exit;
  B62:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B65:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B68:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B70, B90, B94, B119, B123, B138, B144, B173, B177, B189, B195, B220, B224, B238, B244, B269, B273, B278, B282, B307, B311, B318, B337, B343, B350, B355;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      70: goto B70;
      90: goto B90;
      94: goto B94;
      119: goto B119;
      123: goto B123;
      138: goto B138;
      144: goto B144;
      173: goto B173;
      177: goto B177;
      189: goto B189;
      195: goto B195;
      220: goto B220;
      224: goto B224;
      238: goto B238;
      244: goto B244;
      269: goto B269;
      273: goto B273;
      278: goto B278;
      282: goto B282;
      307: goto B307;
      311: goto B311;
      318: goto B318;
      337: goto B337;
      343: goto B343;
      350: goto B350;
      355: goto B355;
    else D.Trap('invalid continuation') end;
  B70:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := D.Check(D.Frame^+12);
    v4 := D.ExternalWord(D.Target(7),8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 90;
    D.Invoke(D.Target(7),31);
    Exit;
  B90:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(123); goto B123 end else begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+9;
    D.ResultWord(v5);
    D.ResultWord(12);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 119;
    D.Invoke(D.Target(5),4);
    Exit;
  B119:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B123:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Token(0,1);
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(79);
    PC := 138;
    D.Invoke(D.Target(8),2);
    Exit;
  B138:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(177); goto B177 end else begin D.Step(144); goto B144 end;
  B144:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+13;
    D.ResultWord(v5);
    D.ResultWord(16);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 173;
    D.Invoke(D.Target(5),4);
    Exit;
  B173:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B177:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Pool()+18;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 189;
    D.Invoke(D.Target(7),44);
    Exit;
  B189:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(224); goto B224 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+20;
    D.ResultWord(v5);
    D.ResultWord(13);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 220;
    D.Invoke(D.Target(5),4);
    Exit;
  B220:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B224:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v1);
    v2 := D.Pool()+24;
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 238;
    D.Invoke(D.Target(7),44);
    Exit;
  B238:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(273); goto B273 end else begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+26;
    D.ResultWord(v5);
    D.ResultWord(13);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 269;
    D.Invoke(D.Target(5),4);
    Exit;
  B269:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B273:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 278;
    D.Invoke(D.Target(8),3);
    Exit;
  B278:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(311); goto B311 end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+30;
    D.ResultWord(v5);
    D.ResultWord(9);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 307;
    D.Invoke(D.Target(5),4);
    Exit;
  B307:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B311:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(Int64(v1)+18);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 318;
    D.Invoke(D.Target(7),12);
    Exit;
  B318:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Check(Int64(v2)+26);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Check(Int64(v6)+26);
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := -(1);
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    PC := 337;
    D.Invoke(D.Target(7),17);
    Exit;
  B337:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(350); goto B350 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(Int64(v1)+18);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v3);
    PC := 350;
    D.Invoke(D.Target(7),12);
    Exit;
  B350:
    v1 := D.Check(D.Frame^+12);
    D.ResultWord(v1);
    PC := 355;
    D.Invoke(D.Target(7),36);
    Exit;
  B355:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B357, B414, B415, B429, B435, B451, B454;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      357: goto B357;
      414: goto B414;
      415: goto B415;
      429: goto B429;
      435: goto B435;
      451: goto B451;
      454: goto B454;
    else D.Trap('invalid continuation') end;
  B357:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Check(D.Frame^+4);
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v13) + (4));
    v15 := SarLongInt(v14,2 and 31);
    Inc(D.Words[D.Check(v12)],v15);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(D.Frame^+11)] := v17;
    v18 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v18)],1);
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v19;
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    if (0<0) or (0>v21) then D.Trap('range');
    v22 := D.Bytes[D.ByteIndex(v20,0)];
    v23 := Ord(v22 = 36);
    if v23=0 then begin D.Step(415); goto B415 end else begin D.Step(414); goto B414 end;
  B414:
    D.ReturnFrame();
    Exit;
  B415:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(79);
    PC := 429;
    D.Enter(2,D.Frame^);
    Exit;
  B429:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(454); goto B454 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Pool()+33;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(7),14);
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 451;
    D.IndirectCall();
    Exit;
  B451:
    D.Release(2);
    D.Finished^ := True;
    Exit;
  B454:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B455, B463, B466, B470, B475;
  var v1, v2: LongInt;
  begin
    case PC of
      455: goto B455;
      463: goto B463;
      466: goto B466;
      470: goto B470;
      475: goto B475;
    else D.Trap('invalid continuation') end;
  B455:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 131;
    v1 := D.Words[D.Check(Int64(131)+0)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(475); goto B475 end else begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 470;
    D.Enter(3,D.Frame^);
    Exit;
  B470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(463); goto B463 end;
  B475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B476;
  begin
    case PC of
      476: goto B476;
    else D.Trap('invalid continuation') end;
  B476:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B477, B484, B498, B502, B506, B510, B514, B519, B537;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      477: goto B477;
      484: goto B484;
      498: goto B498;
      502: goto B502;
      506: goto B506;
      510: goto B510;
      514: goto B514;
      519: goto B519;
      537: goto B537;
    else D.Trap('invalid continuation') end;
  B477:
    D.Reserve(3);
    D.ResetPorts();
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    v3 := LongInt(Int64(8519921) + (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if v4=0 then begin D.Step(519); goto B519 end else begin D.Step(498); goto B498 end;
  B498:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    PC := 502;
    D.Enter(6,D.Frame^);
    Exit;
  B502:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    PC := 506;
    D.Enter(6,D.Frame^);
    Exit;
  B506:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    PC := 510;
    D.Enter(6,D.Frame^);
    Exit;
  B510:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    PC := 514;
    D.Enter(6,D.Frame^);
    Exit;
  B514:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 64;
    PC := 519;
    D.Enter(6,D.Frame^);
    Exit;
  B519:
    D.Words[D.Check(D.Frame^+5)] := 1564675;
    D.Words[D.Check(Int64(1564675)+0)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(484); goto B484 end else begin D.Step(537); goto B537 end;
  B537:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B538, B545, B546, B551, B554;
  var v1, v2: LongInt;
  begin
    case PC of
      538: goto B538;
      545: goto B545;
      546: goto B546;
      551: goto B551;
      554: goto B554;
    else D.Trap('invalid continuation') end;
  B538:
    v1 := D.ExternalWord(D.Target(6),2);
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.Step(546); goto B546 end else begin D.Step(545); goto B545 end;
  B545:
    PC := 546;
    D.Enter(5,D.Frame^);
    Exit;
  B546:
    v1 := D.ExternalWord(D.Target(7),2);
    D.Mask^ := v1;
    PC := 551;
    D.Enter(4,D.Frame^);
    Exit;
  B551:
    PC := 554;
    D.Invoke(D.Target(7),49);
    Exit;
  B554:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..68: Routine1;
    70..355: Routine2;
    357..454: Routine3;
    455..475: Routine4;
    476..476: Routine6;
    477..537: Routine5;
    538..554: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
