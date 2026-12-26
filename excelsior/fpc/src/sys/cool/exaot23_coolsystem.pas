unit ExAot23_coolSystem;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cool/coolSystem.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init23(var Image: TCodeModule);
procedure Run23(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init23(var Image: TCodeModule);
  const DataBytes: array[0..127] of Byte = (
    99,111,111,108,83,121,115,116,101,109,0,0,37,36,50,100,45,37,36,50,100,45,37,36,50,100,32,32,37,36,50,100,
    58,37,36,50,100,46,37,36,50,100,0,0,73,2,0,0,76,0,0,0,169,0,0,0,189,0,0,0,95,0,0,0,
    91,0,0,0,85,0,0,0,83,1,0,0,231,0,0,0,141,1,0,0,170,1,0,0,176,1,0,0,182,1,0,0,
    229,1,0,0,30,2,0,0,209,0,0,0,25,1,0,0,150,1,0,0,69,2,0,0,6,0,0,0,16,0,0,0);

  begin with Image do begin
    Name := 'coolSystem'; Path := Name+'.pas';
    Pool := 11; Procs := 19; Code := Procs;
    Multi := 1; Extra := 16;
    Globals := 14; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 43;
    Imports[2].Target := 7;
    Imports[3].Target := 46;
    Imports[4].Target := 34;
    Imports[5].Target := 52;
  end end;

procedure Run23(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B76, B84;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      76: goto B76;
      84: goto B84;
    else D.Trap('invalid continuation') end;
  B76:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 84;
    D.Invoke(D.Target(4),5);
    Exit;
  B84:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B85, B90;
  var v1, v2: LongInt;
  begin
    case PC of
      85: goto B85;
      90: goto B90;
    else D.Trap('invalid continuation') end;
  B85:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 90;
    D.Invoke(D.Target(3),6);
    Exit;
  B90:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B91, B94;
  begin
    case PC of
      91: goto B91;
      94: goto B94;
    else D.Trap('invalid continuation') end;
  B91:
    PC := 94;
    D.Invoke(D.Target(5),1);
    Exit;
  B94:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B95, B121, B166;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      95: goto B95;
      121: goto B121;
      166: goto B166;
    else D.Trap('invalid continuation') end;
  B95:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Check(D.Frame^+8);
    v8 := D.Check(D.Frame^+9);
    v9 := D.Check(D.Frame^+10);
    v10 := D.Check(D.Frame^+11);
    v11 := D.Check(D.Frame^+12);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 121;
    D.Invoke(D.Target(5),9);
    Exit;
  B121:
    D.Release(2);
    v1 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+3;
    D.ResultWord(v5);
    D.ResultWord(30);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := KronosDivide(v9,100,kdMod);
    D.Words[D.Check(Int64(v6)+2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v6)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+5)] := v13;
    D.RestoreValues(v6);
    D.ResultWord(5);
    PC := 166;
    D.Invoke(D.Target(2),5);
    Exit;
  B166:
    D.Release(8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B169, B186;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      169: goto B169;
      186: goto B186;
    else D.Trap('invalid continuation') end;
  B169:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 186;
    D.Invoke(D.Target(2),5);
    Exit;
  B186:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B189, B206;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      189: goto B189;
      206: goto B206;
    else D.Trap('invalid continuation') end;
  B189:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 206;
    D.Invoke(D.Target(2),4);
    Exit;
  B206:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B209, B215, B230;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      209: goto B209;
      215: goto B215;
      230: goto B230;
    else D.Trap('invalid continuation') end;
  B209:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(215); goto B215 end;
  B215:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(215); goto B215 end else begin D.Step(230); goto B230 end;
  B230:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B231, B243, B246, B248, B249, B254, B272, B277;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      231: goto B231;
      243: goto B243;
      246: goto B246;
      248: goto B248;
      249: goto B249;
      254: goto B254;
      272: goto B272;
      277: goto B277;
    else D.Trap('invalid continuation') end;
  B231:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(246); goto B246 end end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(246); goto B246 end;
  B246:
    v1 := D.Argument();
    if v1=0 then begin D.Step(249); goto B249 end else begin D.Step(248); goto B248 end;
  B248:
    D.ReturnFrame();
    Exit;
  B249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 15);
    if v2=0 then begin D.Step(272); goto B272 end else begin D.Step(254); goto B254 end;
  B254:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+(v7))] := v8;
    begin D.Step(277); goto B277 end;
  B272:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 277;
    D.Invoke(D.Target(6),2);
    Exit;
  B277:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B281, B291, B300, B306, B317, B322, B328, B337;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      281: goto B281;
      291: goto B291;
      300: goto B300;
      306: goto B306;
      317: goto B317;
      322: goto B322;
      328: goto B328;
      337: goto B337;
    else D.Trap('invalid continuation') end;
  B281:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(328); goto B328 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 317;
    D.Invoke(D.Target(6),2);
    Exit;
  B317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(306); goto B306 end else begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(291); goto B291 end else begin D.Step(337); goto B337 end;
  B337:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B339, B350, B359, B376, B381, B387, B388, B390, B396;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      339: goto B339;
      350: goto B350;
      359: goto B359;
      376: goto B376;
      381: goto B381;
      387: goto B387;
      388: goto B388;
      390: goto B390;
      396: goto B396;
    else D.Trap('invalid continuation') end;
  B339:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 15);
    if v4=0 then begin D.Step(376); goto B376 end else begin D.Step(350); goto B350 end;
  B350:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(376); goto B376 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v4)+(v5))] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.ReturnFrame();
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 381;
    D.Invoke(D.Target(6),1);
    Exit;
  B381:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(388); goto B388 end else begin D.Step(387); goto B387 end;
  B387:
    D.ReturnFrame();
    Exit;
  B388:
    PC := 390;
    D.Enter(16,D.Frame^);
    Exit;
  B390:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 396;
    D.Invoke(D.Target(6),1);
    Exit;
  B396:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B397, B405;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      397: goto B397;
      405: goto B405;
    else D.Trap('invalid continuation') end;
  B397:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 405;
    D.Invoke(D.Target(6),3);
    Exit;
  B405:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B406, B413;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      406: goto B406;
      413: goto B413;
    else D.Trap('invalid continuation') end;
  B406:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 413;
    D.Enter(7,D.Frame^);
    Exit;
  B413:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v4)+2)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B426, B431;
  var v1, v2: LongInt;
  begin
    case PC of
      426: goto B426;
      431: goto B431;
    else D.Trap('invalid continuation') end;
  B426:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 431;
    D.Enter(17,D.Frame^);
    Exit;
  B431:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B432, B437;
  var v1, v2: LongInt;
  begin
    case PC of
      432: goto B432;
      437: goto B437;
    else D.Trap('invalid continuation') end;
  B432:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 437;
    D.Enter(17,D.Frame^);
    Exit;
  B437:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B438, B451, B454, B461, B465, B470, B479, B481, B484;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      438: goto B438;
      451: goto B451;
      454: goto B454;
      461: goto B461;
      465: goto B465;
      470: goto B470;
      479: goto B479;
      481: goto B481;
      484: goto B484;
    else D.Trap('invalid continuation') end;
  B438:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(454); goto B454 end else begin D.Step(451); goto B451 end;
  B451:
    D.Trap('TRAP 72');
    Exit;
  B454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(481); goto B481 end else begin D.Step(461); goto B461 end;
  B461:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(465); goto B465 end;
  B465:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(481); goto B481 end else begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 479;
    D.Enter(8,D.Frame^);
    Exit;
  B479:
    begin D.Step(465); goto B465 end;
  B481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 484;
    D.Enter(8,D.Frame^);
    Exit;
  B484:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B485, B496, B499, B503, B515, B522, B526, B534;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      485: goto B485;
      496: goto B496;
      499: goto B499;
      503: goto B503;
      515: goto B515;
      522: goto B522;
      526: goto B526;
      534: goto B534;
    else D.Trap('invalid continuation') end;
  B485:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(499); goto B499 end else begin D.Step(496); goto B496 end;
  B496:
    D.Trap('TRAP 72');
    Exit;
  B499:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 503;
    D.Enter(7,D.Frame^);
    Exit;
  B503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(522); goto B522 end else begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    D.ReturnFrame();
    Exit;
  B522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(534); goto B534 end else begin D.Step(526); goto B526 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    D.ReturnFrame();
    Exit;
  B534:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B542, B553, B556, B562, B564, B579;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      542: goto B542;
      553: goto B553;
      556: goto B556;
      562: goto B562;
      564: goto B564;
      579: goto B579;
    else D.Trap('invalid continuation') end;
  B542:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(556); goto B556 end else begin D.Step(553); goto B553 end;
  B553:
    D.Trap('TRAP 72');
    Exit;
  B556:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(564); goto B564 end else begin D.Step(562); goto B562 end;
  B562:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Check(D.Frame^+6);
    D.ResultWord(v9);
    D.ResultWord(2);
    PC := 579;
    D.Enter(8,D.Frame^);
    Exit;
  B579:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B581, B584;
  begin
    case PC of
      581: goto B581;
      584: goto B584;
    else D.Trap('invalid continuation') end;
  B581:
    D.Trap('TRAP 81');
    Exit;
  B584:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B585, B602, B608;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      585: goto B585;
      602: goto B602;
      608: goto B608;
    else D.Trap('invalid continuation') end;
  B585:
    v1 := D.Token(0,18);
    D.Words[D.Global(2)] := v1;
    v2 := D.Token(0,18);
    D.Words[D.Global(3)] := v2;
    v3 := D.Token(0,18);
    D.Words[D.Global(4)] := v3;
    v4 := D.Token(0,18);
    D.Words[D.Global(5)] := v4;
    PC := 602;
    D.Enter(15,D.Frame^);
    Exit;
  B602:
    v1 := D.Token(0,16);
    D.ResultWord(v1);
    PC := 608;
    D.Invoke(D.Target(6),9);
    Exit;
  B608:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..84: Routine1;
    85..90: Routine6;
    91..94: Routine5;
    95..166: Routine4;
    169..186: Routine2;
    189..206: Routine3;
    209..230: Routine15;
    231..277: Routine8;
    281..337: Routine16;
    339..396: Routine7;
    397..405: Routine9;
    406..413: Routine17;
    426..431: Routine10;
    432..437: Routine11;
    438..484: Routine12;
    485..534: Routine13;
    542..579: Routine14;
    581..584: Routine18;
    585..608: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
