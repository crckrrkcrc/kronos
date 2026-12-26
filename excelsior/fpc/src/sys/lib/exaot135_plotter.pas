unit ExAot135_Plotter;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/Plotter.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init135(var Image: TCodeModule);
procedure Run135(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init135(var Image: TCodeModule);
  const DataBytes: array[0..199] of Byte = (
    80,108,111,116,116,101,114,0,119,0,0,0,114,0,0,0,177,8,0,0,72,2,0,0,80,2,0,0,88,2,0,0,
    102,2,0,0,122,2,0,0,142,2,0,0,164,2,0,0,195,2,0,0,219,2,0,0,249,3,0,0,23,8,0,0,
    34,8,0,0,55,8,0,0,12,7,0,0,67,7,0,0,241,7,0,0,34,4,0,0,26,5,0,0,104,5,0,0,
    170,5,0,0,226,5,0,0,30,6,0,0,85,8,0,0,99,8,0,0,113,8,0,0,49,1,0,0,176,0,0,0,
    224,0,0,0,12,1,0,0,128,1,0,0,176,1,0,0,220,1,0,0,17,2,0,0,132,3,0,0,253,2,0,0,
    18,3,0,0,23,4,0,0,115,5,0,0,165,6,0,0,51,6,0,0,164,7,0,0,120,8,0,0,135,8,0,0,
    18,0,0,0,12,0,0,0);

  begin with Image do begin
    Name := 'Plotter'; Path := Name+'.pas';
    Pool := 4; Procs := 44; Code := Procs;
    Multi := 1; Extra := 12;
    Globals := 28; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 46;
    Imports[2].Target := 36;
    Imports[3].Target := 33;
    Imports[4].Target := 58;
    Imports[5].Target := 56;
    Imports[6].Target := 55;
    Imports[7].Target := 71;
  end end;

procedure Run135(var PC: Integer; const D: TDirectContext);
  procedure Routine27;
  label B176, B211, B219, B223;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      176: goto B176;
      211: goto B211;
      219: goto B219;
      223: goto B223;
    else D.Trap('invalid continuation') end;
  B176:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(7) + (v6));
    D.Words[D.Check(Int64(v4)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(Int64(v10)+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v13)+3)] := 0;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v14)+5)] := 0;
    v15 := D.Words[D.Global(13)];
    D.Store(v15);
    v16 := D.Words[D.Global(12)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(13);
    PC := 211;
    D.IndirectCall();
    Exit;
  B211:
    v1 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(223); goto B223 end else begin D.Step(219); goto B219 end;
  B219:
    v1 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(223); goto B223 end;
  B223:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B224, B255, B263, B267;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      224: goto B224;
      255: goto B255;
      263: goto B263;
      267: goto B267;
    else D.Trap('invalid continuation') end;
  B224:
    D.SaveValues();
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := LongInt(Int64(7) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(Int64(v7)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+3)] := 0;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v11)+5)] := 0;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(13);
    PC := 255;
    D.Invoke(D.Target(6),69);
    Exit;
  B255:
    v1 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(267); goto B267 end else begin D.Step(263); goto B263 end;
  B263:
    v1 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(267); goto B267 end;
  B267:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B268, B286, B292, B300, B304;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      268: goto B268;
      286: goto B286;
      292: goto B292;
      300: goto B300;
      304: goto B304;
    else D.Trap('invalid continuation') end;
  B268:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Token(6,69);
    D.Words[D.Global(13)] := v5;
    v6 := -(1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 286;
    D.Enter(27,D.Frame^);
    Exit;
  B286:
    v1 := D.Words[D.Global(13)];
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 292;
    D.IndirectCall();
    Exit;
  B292:
    v1 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(304); goto B304 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(304); goto B304 end;
  B304:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B305, B324, B332, B337, B347, B357, B362, B363, B370, B375;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      305: goto B305;
      324: goto B324;
      332: goto B332;
      337: goto B337;
      347: goto B347;
      357: goto B357;
      362: goto B362;
      363: goto B363;
      370: goto B370;
      375: goto B375;
    else D.Trap('invalid continuation') end;
  B305:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Pool()+2;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 324;
    D.Invoke(D.Target(6),1);
    Exit;
  B324:
    v1 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(337); goto B337 end else begin D.Step(332); goto B332 end;
  B332:
    v1 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B337:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Reserve(0);
    v3 := D.Check(D.Frame^+7);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 347;
    D.Enter(28,D.Frame^);
    Exit;
  B347:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(363); goto B363 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 362;
    D.Invoke(D.Target(6),3);
    Exit;
  B362:
    D.ReturnFrame();
    Exit;
  B363:
    v1 := D.Words[D.Global(12)];
    v2 := D.ExternalWord(D.Target(6),2);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(375); goto B375 end else begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Global(12);
    D.ResultWord(v1);
    PC := 375;
    D.Invoke(D.Target(6),3);
    Exit;
  B375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(12)] := v1;
    v2 := D.Token(0,29);
    D.Words[D.Global(13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(4)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B384, B405, B412, B416, B418, B423, B426, B431;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      384: goto B384;
      405: goto B405;
      412: goto B412;
      416: goto B416;
      418: goto B418;
      423: goto B423;
      426: goto B426;
      431: goto B431;
    else D.Trap('invalid continuation') end;
  B384:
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
    v5 := D.ExternalWord(D.Target(7),1);
    v6 := D.Check(Int64(v5)+18);
    v7 := D.Check(D.Frame^+7);
    D.ResultWord(v6);
    D.ResultWord(4);
    D.ResultWord(v7);
    PC := 405;
    D.Invoke(D.Target(7),1);
    Exit;
  B405:
    v1 := D.ExternalWord(D.Target(7),3);
    D.Words[D.Global(2)] := v1;
    if v1=0 then begin D.Step(418); goto B418 end else begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 416;
    D.Enter(26,D.Frame^);
    Exit;
  B416:
    begin D.Step(423); goto B423 end;
  B418:
    v1 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B423:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(431); goto B431 end else begin D.Step(426); goto B426 end;
  B426:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 431;
    D.Enter(29,D.Frame^);
    Exit;
  B431:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B432, B447, B452, B460, B468, B474;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      432: goto B432;
      447: goto B447;
      452: goto B452;
      460: goto B460;
      468: goto B468;
      474: goto B474;
    else D.Trap('invalid continuation') end;
  B432:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := -(2);
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    v6 := D.Words[D.Check(D.Frame^+6)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 < v8);
    if v9=0 then begin D.Step(468); goto B468 end else begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(460); goto B460 end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(474); goto B474 end;
  B460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(474); goto B474 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B476, B495, B504, B516, B525;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      476: goto B476;
      495: goto B495;
      504: goto B504;
      516: goto B516;
      525: goto B525;
    else D.Trap('invalid continuation') end;
  B476:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(15)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1000);
    PC := 495;
    D.Enter(31,D.Frame^);
    Exit;
  B495:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(14)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1000);
    PC := 504;
    D.Enter(31,D.Frame^);
    Exit;
  B504:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(14)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1000);
    PC := 516;
    D.Enter(31,D.Frame^);
    Exit;
  B516:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1000);
    PC := 525;
    D.Enter(31,D.Frame^);
    Exit;
  B525:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B529, B537, B540, B545, B547, B553, B561, B575, B580, B582;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      529: goto B529;
      537: goto B537;
      540: goto B540;
      545: goto B545;
      547: goto B547;
      553: goto B553;
      561: goto B561;
      575: goto B575;
      580: goto B580;
      582: goto B582;
    else D.Trap('invalid continuation') end;
  B529:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(540); goto B540 end else begin D.Step(537); goto B537 end;
  B537:
    D.Trap('TRAP 72');
    Exit;
  B540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(3) shr (v1 and 31)));
    if v2=0 then begin D.Step(547); goto B547 end else begin D.Step(545); goto B545 end;
  B545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B547:
    D.Words[D.Check(D.Frame^+5)] := 2;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(553); goto B553 end;
  B553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    v5 := Ord(v4 > 1);
    if v5=0 then begin D.Step(575); goto B575 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v7,v8,kdDiv);
    D.Words[D.Check(D.Frame^+6)] := v9;
    begin D.Step(553); goto B553 end;
  B575:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(582); goto B582 end else begin D.Step(580); goto B580 end;
  B580:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B582:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B584, B591;
  var v1: LongInt;
  begin
    case PC of
      584: goto B584;
      591: goto B591;
    else D.Trap('invalid continuation') end;
  B584:
    v1 := -(1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 591;
    D.Enter(27,D.Frame^);
    Exit;
  B591:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B592, B599;
  var v1: LongInt;
  begin
    case PC of
      592: goto B592;
      599: goto B599;
    else D.Trap('invalid continuation') end;
  B592:
    v1 := -(1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 599;
    D.Enter(27,D.Frame^);
    Exit;
  B599:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B600, B611;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      600: goto B600;
      611: goto B611;
    else D.Trap('invalid continuation') end;
  B600:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 611;
    D.Enter(27,D.Frame^);
    Exit;
  B611:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B614, B631;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      614: goto B614;
      631: goto B631;
    else D.Trap('invalid continuation') end;
  B614:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.ResultWord(20);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 631;
    D.Enter(27,D.Frame^);
    Exit;
  B631:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B634, B651;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      634: goto B634;
      651: goto B651;
    else D.Trap('invalid continuation') end;
  B634:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.ResultWord(19);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 651;
    D.Enter(27,D.Frame^);
    Exit;
  B651:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B654, B661, B665, B667, B668, B671, B672, B675;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      654: goto B654;
      661: goto B661;
      665: goto B665;
      667: goto B667;
      668: goto B668;
      671: goto B671;
      672: goto B672;
      675: goto B675;
    else D.Trap('invalid continuation') end;
  B654:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(665); goto B665 end end else begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Argument();
    if v1=0 then begin D.Step(671); goto B671 end else begin D.Step(667); goto B667 end;
  B667:
    PC := 668;
    D.Enter(1,D.Frame^);
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 671;
    D.Enter(5,D.Frame^);
    Exit;
  B671:
    PC := 672;
    D.Enter(2,D.Frame^);
    Exit;
  B672:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 675;
    D.Enter(5,D.Frame^);
    Exit;
  B675:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B676, B683, B687, B689, B690, B693, B694, B697, B700, B703, B706;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      676: goto B676;
      683: goto B683;
      687: goto B687;
      689: goto B689;
      690: goto B690;
      693: goto B693;
      694: goto B694;
      697: goto B697;
      700: goto B700;
      703: goto B703;
      706: goto B706;
    else D.Trap('invalid continuation') end;
  B676:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(687); goto B687 end end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v1 <> v3);
    D.ResultWord(v4);
    begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Argument();
    if v1=0 then begin D.Step(693); goto B693 end else begin D.Step(689); goto B689 end;
  B689:
    PC := 690;
    D.Enter(1,D.Frame^);
    Exit;
  B690:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 693;
    D.Enter(5,D.Frame^);
    Exit;
  B693:
    PC := 694;
    D.Enter(2,D.Frame^);
    Exit;
  B694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 697;
    D.Enter(5,D.Frame^);
    Exit;
  B697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 700;
    D.Enter(5,D.Frame^);
    Exit;
  B700:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 703;
    D.Enter(5,D.Frame^);
    Exit;
  B703:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 706;
    D.Enter(5,D.Frame^);
    Exit;
  B706:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B707, B728;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      707: goto B707;
      728: goto B728;
    else D.Trap('invalid continuation') end;
  B707:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(3);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := v7;
    D.ResultWord(21);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 728;
    D.Enter(27,D.Frame^);
    Exit;
  B728:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B731, B762;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      731: goto B731;
      762: goto B762;
    else D.Trap('invalid continuation') end;
  B731:
    D.SaveValues();
    v1 := D.Reserve(7);
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v8;
    D.ResultWord(22);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 762;
    D.Enter(27,D.Frame^);
    Exit;
  B762:
    D.Release(7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B765, B785;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      765: goto B765;
      785: goto B785;
    else D.Trap('invalid continuation') end;
  B765:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := Abs(v7);
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) * (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) * (v11));
    v13 := LongInt(Int64(v10) + (v12));
    D.ResultWord(v13);
    PC := 785;
    D.Enter(33,D.Frame^);
    Exit;
  B785:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B786, B855, B857, B896;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43: LongInt;
  begin
    case PC of
      786: goto B786;
      855: goto B855;
      857: goto B857;
      896: goto B896;
    else D.Trap('invalid continuation') end;
  B786:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+12)] := v12;
    v13 := D.Words[D.Check(D.Frame^-1)];
    v14 := LongInt(Int64(v13) * (v13));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := LongInt(Int64(v15) * (v15));
    v17 := LongInt(Int64(v14) - (v16));
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := LongInt(Int64(v18) * (v18));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := LongInt(Int64(v21) * (v21));
    v23 := LongInt(Int64(v20) - (v22));
    D.Words[D.Check(D.Frame^+13)] := v23;
    v24 := D.Words[D.Check(D.Frame^-1)];
    v25 := LongInt(Int64(v24) * (v24));
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := LongInt(Int64(v26) * (v26));
    v28 := LongInt(Int64(v25) - (v27));
    v29 := D.Words[D.Check(D.Frame^+8)];
    v30 := LongInt(Int64(v29) * (v29));
    v31 := LongInt(Int64(v28) + (v30));
    v32 := D.Words[D.Check(D.Frame^+4)];
    v33 := LongInt(Int64(v32) * (v32));
    v34 := LongInt(Int64(v31) - (v33));
    D.Words[D.Check(D.Frame^+14)] := v34;
    v35 := D.Words[D.Check(D.Frame^+9)];
    v36 := D.Words[D.Check(D.Frame^+12)];
    v37 := LongInt(Int64(v35) * (v36));
    v38 := D.Words[D.Check(D.Frame^+10)];
    v39 := D.Words[D.Check(D.Frame^+11)];
    v40 := LongInt(Int64(v38) * (v39));
    v41 := LongInt(Int64(v37) - (v40));
    v42 := LongInt(Int64(2) * (v41));
    D.Words[D.Check(D.Frame^+15)] := v42;
    v43 := Ord(v42=0);
    if v43=0 then begin D.Step(857); goto B857 end else begin D.Step(855); goto B855 end;
  B855:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B857:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) - (v7));
    v9 := D.Words[D.Check(D.Frame^+15)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v8,v9,kdDiv);
    D.Words[D.Check(Int64(v1)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^-3)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := LongInt(Int64(v15) * (v16));
    v18 := LongInt(Int64(v14) - (v17));
    v19 := D.Words[D.Check(D.Frame^+15)];
    if v19=0 then D.Trap('division by zero');
    v20 := KronosDivide(v18,v19,kdDiv);
    D.Words[D.Check(Int64(v11)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v21);
    D.SaveValues();
    v22 := D.Words[D.Check(D.Frame^-1)];
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.Words[D.Check(D.Frame^-4)];
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Words[D.Check(D.Frame^-3)];
    v27 := D.Words[D.Check(Int64(v26)+0)];
    v28 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v25);
    D.ResultWord(v27);
    PC := 896;
    D.Enter(35,v28);
    Exit;
  B896:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B900, B964, B968, B970, B995, B1015;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      900: goto B900;
      964: goto B964;
      968: goto B968;
      970: goto B970;
      995: goto B995;
      1015: goto B1015;
    else D.Trap('invalid continuation') end;
  B900:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.Words[D.Check(Int64(v5)+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.Words[D.Check(D.Frame^+5)] := v11;
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.Check(Int64(v12)+13)] := v14;
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    D.Words[D.Check(Int64(v15)+14)] := v17;
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    D.Words[D.Check(Int64(v18)+7)] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(D.Frame^)];
    v23 := D.Words[D.Check(Int64(v22)+4)];
    D.Words[D.Check(Int64(v21)+6)] := v23;
    v24 := D.Reserve(4);
    v25 := D.Words[D.Check(D.Frame^)];
    v26 := LongInt(Int64(v25) + (9));
    D.Words[D.Check(Int64(v24)+0)] := v26;
    v27 := D.Words[D.Check(D.Frame^)];
    v28 := LongInt(Int64(v27) + (10));
    D.Words[D.Check(Int64(v24)+1)] := v28;
    v29 := D.Words[D.Check(D.Frame^)];
    v30 := LongInt(Int64(v29) + (15));
    D.Words[D.Check(Int64(v24)+2)] := v30;
    v31 := D.Words[D.Check(D.Frame^)];
    v32 := D.Words[D.Check(Int64(v31)+11)];
    D.Words[D.Check(Int64(v24)+3)] := v32;
    v33 := D.Words[D.Check(D.Frame^)];
    v34 := D.Words[D.Check(Int64(v33)+12)];
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Check(D.Frame^)];
    v38 := D.Words[D.Check(Int64(v37)+13)];
    v39 := D.Words[D.Check(D.Frame^)];
    v40 := D.Words[D.Check(Int64(v39)+14)];
    D.ResultWord(v34);
    D.ResultWord(v35);
    D.ResultWord(v36);
    D.ResultWord(v38);
    D.ResultWord(v40);
    PC := 964;
    D.Enter(36,D.Frame^);
    Exit;
  B964:
    D.Release(4);
    v1 := D.Argument();
    if v1=0 then begin D.Step(970); goto B970 end else begin D.Step(968); goto B968 end;
  B968:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B970:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+14)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v5) * (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+13)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+12)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+14)];
    v19 := LongInt(Int64(v16) - (v18));
    v20 := LongInt(Int64(v14) * (v19));
    v21 := LongInt(Int64(v10) - (v20));
    v22 := Ord(v21 < 0);
    if v22=0 then begin D.Step(1015); goto B1015 end else begin D.Step(995); goto B995 end;
  B995:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.Words[D.Check(Int64(v3)+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+12)];
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+14)];
    D.Words[D.Check(Int64(v10)+12)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v13)+14)] := v14;
    begin D.Step(1015); goto B1015 end;
  B1015:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1017, B1022, B1024, B1030, B1031, B1044;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1017: goto B1017;
      1022: goto B1022;
      1024: goto B1024;
      1030: goto B1030;
      1031: goto B1031;
      1044: goto B1044;
    else D.Trap('invalid continuation') end;
  B1017:
    D.SaveValues();
    D.Reserve(6);
    PC := 1022;
    D.Enter(34,D.Frame^);
    Exit;
  B1022:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1030;
    D.Enter(6,D.Frame^);
    Exit;
  B1030:
    D.ReturnFrame();
    Exit;
  B1031:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1044;
    D.Enter(9,D.Frame^);
    Exit;
  B1044:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B1047;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1047: goto B1047;
    else D.Trap('invalid continuation') end;
  B1047:
    v1 := D.ExternalWord(D.Target(6),8);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(6),9);
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1058, B1082, B1084, B1086, B1087, B1094, B1102, B1107, B1119, B1121, B1123, B1124, B1133, B1135, B1137, B1138, B1143, B1172, B1177, B1184, B1186, B1188, B1189, B1194, B1218, B1226, B1253, B1254, B1284, B1286, B1288, B1289, B1298;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1058: goto B1058;
      1082: goto B1082;
      1084: goto B1084;
      1086: goto B1086;
      1087: goto B1087;
      1094: goto B1094;
      1102: goto B1102;
      1107: goto B1107;
      1119: goto B1119;
      1121: goto B1121;
      1123: goto B1123;
      1124: goto B1124;
      1133: goto B1133;
      1135: goto B1135;
      1137: goto B1137;
      1138: goto B1138;
      1143: goto B1143;
      1172: goto B1172;
      1177: goto B1177;
      1184: goto B1184;
      1186: goto B1186;
      1188: goto B1188;
      1189: goto B1189;
      1194: goto B1194;
      1218: goto B1218;
      1226: goto B1226;
      1253: goto B1253;
      1254: goto B1254;
      1284: goto B1284;
      1286: goto B1286;
      1288: goto B1288;
      1289: goto B1289;
      1298: goto B1298;
    else D.Trap('invalid continuation') end;
  B1058:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v8 := D.Check(D.Frame^+9);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Pool()+3;
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 1082;
    D.Invoke(D.Target(6),1);
    Exit;
  B1082:
    PC := 1084;
    D.Enter(37,D.Frame^);
    Exit;
  B1084:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1086); goto B1086 end;
  B1086:
    D.ReturnFrame();
    Exit;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(515);
    PC := 1094;
    D.Invoke(D.Target(7),10);
    Exit;
  B1094:
    v1 := D.ExternalWord(D.Target(7),3);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1102); goto B1102 end;
  B1102:
    v1 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(4);
    PC := 1119;
    D.Invoke(D.Target(6),30);
    Exit;
  B1119:
    PC := 1121;
    D.Enter(37,D.Frame^);
    Exit;
  B1121:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1123); goto B1123 end;
  B1123:
    D.ReturnFrame();
    Exit;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1133;
    D.Invoke(D.Target(6),30);
    Exit;
  B1133:
    PC := 1135;
    D.Enter(37,D.Frame^);
    Exit;
  B1135:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1138); goto B1138 end else begin D.Step(1137); goto B1137 end;
  B1137:
    D.ReturnFrame();
    Exit;
  B1138:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    begin D.Step(1143); goto B1143 end;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1172); goto B1172 end;
  B1172:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1184;
    D.Invoke(D.Target(6),30);
    Exit;
  B1184:
    PC := 1186;
    D.Enter(37,D.Frame^);
    Exit;
  B1186:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1189); goto B1189 end else begin D.Step(1188); goto B1188 end;
  B1188:
    D.ReturnFrame();
    Exit;
  B1189:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1289); goto B1289 end else begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(4);
    PC := 1218;
    D.Invoke(D.Target(7),12);
    Exit;
  B1218:
    v1 := D.ExternalWord(D.Target(7),3);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1254); goto B1254 end else begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    PC := 1253;
    D.Enter(18,D.Frame^);
    Exit;
  B1253:
    D.ReturnFrame();
    Exit;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v8) + (3));
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+1)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := LongInt(Cardinal(v14) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v15);
    PC := 1284;
    D.Invoke(D.Target(6),30);
    Exit;
  B1284:
    PC := 1286;
    D.Enter(37,D.Frame^);
    Exit;
  B1286:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1289); goto B1289 end else begin D.Step(1288); goto B1288 end;
  B1288:
    D.ReturnFrame();
    Exit;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1298); goto B1298 end;
  B1298:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+0)] := 1850109008;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1306, B1317, B1318, B1331, B1335, B1346, B1364, B1373, B1380;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1306: goto B1306;
      1317: goto B1317;
      1318: goto B1318;
      1331: goto B1331;
      1335: goto B1335;
      1346: goto B1346;
      1364: goto B1364;
      1373: goto B1373;
      1380: goto B1380;
    else D.Trap('invalid continuation') end;
  B1306:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1317); goto B1317 end;
  B1317:
    D.ReturnFrame();
    Exit;
  B1318:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1850109008);
    D.Words[D.Global(2)] := v3;
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1335); goto B1335 end else begin D.Step(1331); goto B1331 end;
  B1331:
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 255;
    begin D.Step(1346); goto B1346 end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 1364;
    D.Invoke(D.Target(7),12);
    Exit;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1346); goto B1346 end else begin D.Step(1373); goto B1373 end;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(515);
    PC := 1380;
    D.Invoke(D.Target(7),11);
    Exit;
  B1380:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1384;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1384: goto B1384;
    else D.Trap('invalid continuation') end;
  B1384:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(7)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B1395, B1399, B1410, B1424, B1435, B1449;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1395: goto B1395;
      1399: goto B1399;
      1410: goto B1410;
      1424: goto B1424;
      1435: goto B1435;
      1449: goto B1449;
    else D.Trap('invalid continuation') end;
  B1395:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1399); goto B1399 end;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 < 30000);
    if v6=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (v2));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (v5));
    D.Words[D.Check(Int64(v4)+0)] := v6;
    begin D.Step(1399); goto B1399 end;
  B1424:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := Ord(v5 > 60000);
    if v6=0 then begin D.Step(1449); goto B1449 end else begin D.Step(1435); goto B1435 end;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(Int64(v4)+0)] := v6;
    begin D.Step(1424); goto B1424 end;
  B1449:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1450, B1462, B1470, B1474, B1479, B1488, B1496, B1504;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1450: goto B1450;
      1462: goto B1462;
      1470: goto B1470;
      1474: goto B1474;
      1479: goto B1479;
      1488: goto B1488;
      1496: goto B1496;
      1504: goto B1504;
    else D.Trap('invalid continuation') end;
  B1450:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(2)] := 1;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1462;
    D.Enter(38,D.Frame^);
    Exit;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1474); goto B1474 end;
  B1474:
    D.Words[D.Global(15)] := 1;
    D.Words[D.Global(14)] := 0;
    D.ReturnFrame();
    Exit;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 1488;
    D.Enter(33,D.Frame^);
    Exit;
  B1488:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(1000);
    D.ResultWord(v3);
    PC := 1496;
    D.Enter(31,D.Frame^);
    Exit;
  B1496:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(1000);
    D.ResultWord(v3);
    PC := 1504;
    D.Enter(31,D.Frame^);
    Exit;
  B1504:
    v1 := D.Argument();
    D.Words[D.Global(14)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1506, B1518, B1526, B1530, B1537, B1546, B1554, B1563;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1506: goto B1506;
      1518: goto B1518;
      1526: goto B1526;
      1530: goto B1530;
      1537: goto B1537;
      1546: goto B1546;
      1554: goto B1554;
      1563: goto B1563;
    else D.Trap('invalid continuation') end;
  B1506:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(2)] := 1;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1518;
    D.Enter(38,D.Frame^);
    Exit;
  B1518:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1526); goto B1526 end;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1530); goto B1530 end;
  B1530:
    D.Words[D.Global(17)] := 1;
    D.Words[D.Global(16)] := 0;
    D.ReturnFrame();
    Exit;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 1546;
    D.Enter(33,D.Frame^);
    Exit;
  B1546:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(1000);
    D.ResultWord(v3);
    PC := 1554;
    D.Enter(31,D.Frame^);
    Exit;
  B1554:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(1000);
    D.ResultWord(v3);
    PC := 1563;
    D.Enter(31,D.Frame^);
    Exit;
  B1563:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1566, B1572, B1580, B1584, B1586;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1566: goto B1566;
      1572: goto B1572;
      1580: goto B1580;
      1584: goto B1584;
      1586: goto B1586;
    else D.Trap('invalid continuation') end;
  B1566:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1580); goto B1580 end end else begin D.Step(1572); goto B1572 end;
  B1572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1850109008);
    D.ResultWord(v3);
    begin D.Step(1580); goto B1580 end;
  B1580:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    if v1=0 then begin D.Step(1586); goto B1586 end else begin D.Step(1584); goto B1584 end;
  B1584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v1;
    begin D.Step(1586); goto B1586 end;
  B1586:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B1587, B1599, B1610, B1621, B1632, B1647, B1661, B1676, B1690, B1696, B1700;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1587: goto B1587;
      1599: goto B1599;
      1610: goto B1610;
      1621: goto B1621;
      1632: goto B1632;
      1647: goto B1647;
      1661: goto B1661;
      1676: goto B1676;
      1690: goto B1690;
      1696: goto B1696;
      1700: goto B1700;
    else D.Trap('invalid continuation') end;
  B1587:
    D.SaveValues();
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1599;
    D.Enter(31,D.Frame^);
    Exit;
  B1599:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(6)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1610;
    D.Enter(31,D.Frame^);
    Exit;
  B1610:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1621;
    D.Enter(31,D.Frame^);
    Exit;
  B1621:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1632;
    D.Enter(31,D.Frame^);
    Exit;
  B1632:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(17)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1000);
    PC := 1647;
    D.Enter(31,D.Frame^);
    Exit;
  B1647:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Global(16)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1000);
    PC := 1661;
    D.Enter(31,D.Frame^);
    Exit;
  B1661:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(17)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1000);
    PC := 1676;
    D.Enter(31,D.Frame^);
    Exit;
  B1676:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Global(16)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(1000);
    PC := 1690;
    D.Enter(31,D.Frame^);
    Exit;
  B1690:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1696;
    D.Enter(32,D.Frame^);
    Exit;
  B1696:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1700;
    D.Enter(32,D.Frame^);
    Exit;
  B1700:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B1701, B1725, B1781, B1794, B1803;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1701: goto B1701;
      1725: goto B1725;
      1781: goto B1781;
      1794: goto B1794;
      1803: goto B1803;
    else D.Trap('invalid continuation') end;
  B1701:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Global(5)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(1803); goto B1803 end else begin D.Step(1725); goto B1725 end;
  B1725:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Check(Int64(v8)+(v6))];
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := v9 and (255);
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := LongInt(RorDWord(Cardinal(v11),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := v12 and (255);
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(RorDWord(Cardinal(v14),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v15;
    v16 := v15 and (255);
    D.Words[D.Check(D.Frame^+11)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(RorDWord(Cardinal(v17),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v18;
    v19 := v18 and (255);
    D.Words[D.Check(D.Frame^+12)] := v19;
    v20 := D.Check(D.Frame^+9);
    v21 := D.Check(D.Frame^+10);
    v22 := D.Check(D.Frame^+11);
    v23 := D.Check(D.Frame^+12);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(v23);
    PC := 1781;
    D.Enter(40,D.Frame^);
    Exit;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 1794;
    D.Enter(6,D.Frame^);
    Exit;
  B1794:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1725); goto B1725 end else begin D.Step(1803); goto B1803 end;
  B1803:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1804, B1812, B1820, B1825, B1829, B1840, B1850, B1851, B1858;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1804: goto B1804;
      1812: goto B1812;
      1820: goto B1820;
      1825: goto B1825;
      1829: goto B1829;
      1840: goto B1840;
      1850: goto B1850;
      1851: goto B1851;
      1858: goto B1858;
    else D.Trap('invalid continuation') end;
  B1804:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1820); goto B1820 end end else begin D.Step(1812); goto B1812 end;
  B1812:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1850109008);
    D.ResultWord(v3);
    begin D.Step(1820); goto B1820 end;
  B1820:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1829); goto B1829 end else begin D.Step(1825); goto B1825 end;
  B1825:
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B1829:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1840;
    D.Enter(39,D.Frame^);
    Exit;
  B1840:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1850;
    D.Enter(32,D.Frame^);
    Exit;
  B1850:
    PC := 1851;
    D.Enter(1,D.Frame^);
    Exit;
  B1851:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1858;
    D.Enter(5,D.Frame^);
    Exit;
  B1858:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1859, B1868, B1876, B1881, B1885, B1893, B1898, B1905, B1917, B1930, B1935, B1947, B1948, B1955;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1859: goto B1859;
      1868: goto B1868;
      1876: goto B1876;
      1881: goto B1881;
      1885: goto B1885;
      1893: goto B1893;
      1898: goto B1898;
      1905: goto B1905;
      1917: goto B1917;
      1930: goto B1930;
      1935: goto B1935;
      1947: goto B1947;
      1948: goto B1948;
      1955: goto B1955;
    else D.Trap('invalid continuation') end;
  B1859:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1876); goto B1876 end end else begin D.Step(1868); goto B1868 end;
  B1868:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1850109008);
    D.ResultWord(v3);
    begin D.Step(1876); goto B1876 end;
  B1876:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1885); goto B1885 end else begin D.Step(1881); goto B1881 end;
  B1881:
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B1885:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1893); goto B1893 end;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1935); goto B1935 end else begin D.Step(1898); goto B1898 end;
  B1898:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1935); goto B1935 end else begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v4 := D.Check(D.Frame^+9);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1917;
    D.Enter(32,D.Frame^);
    Exit;
  B1917:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 1930;
    D.Enter(39,D.Frame^);
    Exit;
  B1930:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1893); goto B1893 end;
  B1935:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v4 := D.Check(D.Frame^+9);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1947;
    D.Enter(32,D.Frame^);
    Exit;
  B1947:
    PC := 1948;
    D.Enter(1,D.Frame^);
    Exit;
  B1948:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1955;
    D.Enter(5,D.Frame^);
    Exit;
  B1955:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B1956, B1978, B1990, B2003, B2012, B2024, B2025, B2032;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1956: goto B1956;
      1978: goto B1978;
      1990: goto B1990;
      2003: goto B2003;
      2012: goto B2012;
      2024: goto B2024;
      2025: goto B2025;
      2032: goto B2032;
    else D.Trap('invalid continuation') end;
  B1956:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+14)] := v9;
    v10 := Ord(v5 <= v9);
    if v10=0 then begin D.Step(2012); goto B2012 end else begin D.Step(1978); goto B1978 end;
  B1978:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v4 := D.Check(D.Frame^+12);
    v5 := D.Check(D.Frame^+13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1990;
    D.Enter(32,D.Frame^);
    Exit;
  B1990:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 2003;
    D.Enter(39,D.Frame^);
    Exit;
  B2003:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1978); goto B1978 end else begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v4 := D.Check(D.Frame^+12);
    v5 := D.Check(D.Frame^+13);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2024;
    D.Enter(32,D.Frame^);
    Exit;
  B2024:
    PC := 2025;
    D.Enter(1,D.Frame^);
    Exit;
  B2025:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 2032;
    D.Enter(5,D.Frame^);
    Exit;
  B2032:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2033, B2039, B2047, B2052, B2056, B2068;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2033: goto B2033;
      2039: goto B2039;
      2047: goto B2047;
      2052: goto B2052;
      2056: goto B2056;
      2068: goto B2068;
    else D.Trap('invalid continuation') end;
  B2033:
    D.SaveValues();
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2047); goto B2047 end end else begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1850109008);
    D.ResultWord(v3);
    begin D.Step(2047); goto B2047 end;
  B2047:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2056); goto B2056 end else begin D.Step(2052); goto B2052 end;
  B2052:
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  B2056:
    D.Store(0);
    v1 := D.Token(0,41);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2068;
    D.Invoke(D.Target(5),1);
    Exit;
  B2068:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2071, B2081;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2071: goto B2071;
      2081: goto B2081;
    else D.Trap('invalid continuation') end;
  B2071:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2081;
    D.Enter(39,D.Frame^);
    Exit;
  B2081:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2082, B2089, B2093, B2095, B2096, B2099, B2102;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2082: goto B2082;
      2089: goto B2089;
      2093: goto B2093;
      2095: goto B2095;
      2096: goto B2096;
      2099: goto B2099;
      2102: goto B2102;
    else D.Trap('invalid continuation') end;
  B2082:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 <> v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2093); goto B2093 end end else begin D.Step(2089); goto B2089 end;
  B2089:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(0 <> v2);
    D.ResultWord(v3);
    begin D.Step(2093); goto B2093 end;
  B2093:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2099); goto B2099 end else begin D.Step(2095); goto B2095 end;
  B2095:
    PC := 2096;
    D.Enter(1,D.Frame^);
    Exit;
  B2096:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2099;
    D.Enter(5,D.Frame^);
    Exit;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2102;
    D.Enter(15,D.Frame^);
    Exit;
  B2102:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2103, B2115, B2119, B2121, B2122, B2126, B2132;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2103: goto B2103;
      2115: goto B2115;
      2119: goto B2119;
      2121: goto B2121;
      2122: goto B2122;
      2126: goto B2126;
      2132: goto B2132;
    else D.Trap('invalid continuation') end;
  B2103:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v5 <> v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(2119); goto B2119 end end else begin D.Step(2115); goto B2115 end;
  B2115:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(0 <> v2);
    D.ResultWord(v3);
    begin D.Step(2119); goto B2119 end;
  B2119:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2126); goto B2126 end else begin D.Step(2121); goto B2121 end;
  B2121:
    PC := 2122;
    D.Enter(1,D.Frame^);
    Exit;
  B2122:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2126;
    D.Enter(5,D.Frame^);
    Exit;
  B2126:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2132;
    D.Enter(16,D.Frame^);
    Exit;
  B2132:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2133, B2144;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2133: goto B2133;
      2144: goto B2144;
    else D.Trap('invalid continuation') end;
  B2133:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(23);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2144;
    D.Enter(27,D.Frame^);
    Exit;
  B2144:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2147, B2158;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2147: goto B2147;
      2158: goto B2158;
    else D.Trap('invalid continuation') end;
  B2147:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Reserve(1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2158;
    D.Enter(27,D.Frame^);
    Exit;
  B2158:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2161, B2167;
  var v1: LongInt;
  begin
    case PC of
      2161: goto B2161;
      2167: goto B2167;
    else D.Trap('invalid continuation') end;
  B2161:
    v1 := -(1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 2167;
    D.Enter(27,D.Frame^);
    Exit;
  B2167:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2168, B2182;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2168: goto B2168;
      2182: goto B2182;
    else D.Trap('invalid continuation') end;
  B2168:
    D.Reserve(1);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(13)];
    D.Store(v2);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(13);
    PC := 2182;
    D.IndirectCall();
    Exit;
  B2182:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2183, B2207;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2183: goto B2183;
      2207: goto B2207;
    else D.Trap('invalid continuation') end;
  B2183:
    D.Words[D.Global(6)] := 10;
    D.Words[D.Global(7)] := 10;
    D.Words[D.Global(15)] := 1000;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(16)] := 1000;
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2207;
    D.Invoke(D.Target(8),5);
    Exit;
  B2207:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Global(18)];
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Global(12)] := v2;
    v3 := D.Token(0,30);
    D.Words[D.Global(13)] := v3;
    D.Words[D.Global(3)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2225, B2233;
  begin
    case PC of
      2225: goto B2225;
      2233: goto B2233;
    else D.Trap('invalid continuation') end;
  B2225:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    PC := 2233;
    D.Enter(43,D.Frame^);
    Exit;
  B2233:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    176..223: Routine27;
    224..267: Routine28;
    268..304: Routine29;
    305..375: Routine26;
    384..431: Routine30;
    432..474: Routine31;
    476..525: Routine32;
    529..582: Routine33;
    584..591: Routine1;
    592..599: Routine2;
    600..611: Routine3;
    614..631: Routine4;
    634..651: Routine5;
    654..675: Routine6;
    676..706: Routine7;
    707..728: Routine8;
    731..762: Routine9;
    765..785: Routine35;
    786..896: Routine36;
    900..1015: Routine34;
    1017..1044: Routine10;
    1047..1047: Routine37;
    1058..1298: Routine17;
    1306..1380: Routine18;
    1384..1384: Routine19;
    1395..1449: Routine38;
    1450..1504: Routine20;
    1506..1563: Routine21;
    1566..1586: Routine22;
    1587..1700: Routine40;
    1701..1803: Routine39;
    1804..1858: Routine14;
    1859..1955: Routine15;
    1956..2032: Routine41;
    2033..2068: Routine16;
    2071..2081: Routine11;
    2082..2102: Routine12;
    2103..2132: Routine13;
    2133..2144: Routine23;
    2147..2158: Routine24;
    2161..2167: Routine25;
    2168..2182: Routine42;
    2183..2207: Routine43;
    2225..2233: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
