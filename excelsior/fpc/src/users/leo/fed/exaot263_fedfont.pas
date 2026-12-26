unit ExAot263_fedFont;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from fed/fedFont.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init263(var Image: TCodeModule);
procedure Run263(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init263(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    102,101,100,70,111,110,116,0,89,13,0,0,198,12,0,0,22,13,0,0,64,13,0,0,187,13,0,0,217,13,0,0,
    42,14,0,0,118,14,0,0,75,18,0,0,73,1,0,0,186,0,0,0,140,1,0,0,251,2,0,0,106,4,0,0,
    139,4,0,0,172,4,0,0,232,4,0,0,30,5,0,0,68,5,0,0,117,5,0,0,166,5,0,0,199,5,0,0,
    232,5,0,0,9,6,0,0,42,6,0,0,75,6,0,0,108,6,0,0,141,6,0,0,176,6,0,0,170,7,0,0,
    219,9,0,0,6,10,0,0,57,10,0,0,108,10,0,0,150,10,0,0,201,10,0,0,99,15,0,0,160,0,0,0,
    166,0,0,0,172,0,0,0,179,0,0,0,22,1,0,0,184,2,0,0,135,7,0,0,254,10,0,0,99,12,0,0,
    111,13,0,0,162,14,0,0,8,0,0,0,8,0,0,0,6,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'fedFont'; Path := Name+'.pas';
    Pool := 10; Procs := 40; Code := Procs;
    Multi := 2; Extra := 16;
    Globals := 19; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 37;
    Imports[2].Target := 129;
    Imports[3].Target := 35;
    Imports[4].Target := 55;
    Imports[5].Target := 56;
    Imports[6].Target := 68;
    Imports[7].Target := 66;
    Imports[8].Target := 67;
  end end;

procedure Run263(var PC: Integer; const D: TDirectContext);
  procedure Routine29;
  label B160;
  begin
    case PC of
      160: goto B160;
    else D.Trap('invalid continuation') end;
  B160:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B166;
  begin
    case PC of
      166: goto B166;
    else D.Trap('invalid continuation') end;
  B166:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(4)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B172;
  var v1: LongInt;
  begin
    case PC of
      172: goto B172;
    else D.Trap('invalid continuation') end;
  B172:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(7),4);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B179;
  var v1: LongInt;
  begin
    case PC of
      179: goto B179;
    else D.Trap('invalid continuation') end;
  B179:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B186, B195, B204, B206, B207, B212, B227, B250, B259, B266, B277;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      186: goto B186;
      195: goto B195;
      204: goto B204;
      206: goto B206;
      207: goto B207;
      212: goto B212;
      227: goto B227;
      250: goto B250;
      259: goto B259;
      266: goto B266;
      277: goto B277;
    else D.Trap('invalid continuation') end;
  B186:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(204); goto B204 end end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 610692724);
    D.ResultWord(v4);
    begin D.Step(204); goto B204 end;
  B204:
    v1 := D.Argument();
    if v1=0 then begin D.Step(207); goto B207 end else begin D.Step(206); goto B206 end;
  B206:
    D.ReturnFrame();
    Exit;
  B207:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 255;
    begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (258));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(250); goto B250 end else begin D.Step(227); goto B227 end;
  B227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (258));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    D.ResultWord(v5);
    D.ResultWord(v10);
    PC := 250;
    D.Invoke(D.Target(8),5);
    Exit;
  B250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(212); goto B212 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 266;
    D.Invoke(D.Target(7),2);
    Exit;
  B266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(514);
    PC := 277;
    D.Invoke(D.Target(8),5);
    Exit;
  B277:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B278, B286, B292, B294, B295, B312, B328;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      278: goto B278;
      286: goto B286;
      292: goto B292;
      294: goto B294;
      295: goto B295;
      312: goto B312;
      328: goto B328;
    else D.Trap('invalid continuation') end;
  B278:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(514);
    PC := 286;
    D.Invoke(D.Target(8),4);
    Exit;
  B286:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(295); goto B295 end else begin D.Step(292); goto B292 end;
  B292:
    PC := 294;
    D.Enter(32,D.Frame^);
    Exit;
  B294:
    D.ReturnFrame();
    Exit;
  B295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 610692724;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 312;
    D.Invoke(D.Target(6),5);
    Exit;
  B312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (258));
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(2147483520);
    PC := 328;
    D.Invoke(D.Target(6),6);
    Exit;
  B328:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B329, B337, B344, B351, B354, B356, B358, B359, B363, B367, B368, B382, B390, B392, B395;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      329: goto B329;
      337: goto B337;
      344: goto B344;
      351: goto B351;
      354: goto B354;
      356: goto B356;
      358: goto B358;
      359: goto B359;
      363: goto B363;
      367: goto B367;
      368: goto B368;
      382: goto B382;
      390: goto B390;
      392: goto B392;
      395: goto B395;
    else D.Trap('invalid continuation') end;
  B329:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := Ord(v3 <= 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(354); goto B354 end end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 256);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(354); goto B354 end end else begin D.Step(344); goto B344 end;
  B344:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 256);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(354); goto B354 end end else begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Argument();
    if v1=0 then begin D.Step(359); goto B359 end else begin D.Step(356); goto B356 end;
  B356:
    PC := 358;
    D.Enter(29,D.Frame^);
    Exit;
  B358:
    D.ReturnFrame();
    Exit;
  B359:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    PC := 363;
    D.Enter(33,D.Frame^);
    Exit;
  B363:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(368); goto B368 end else begin D.Step(367); goto B367 end;
  B367:
    D.ReturnFrame();
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 382;
    D.Invoke(D.Target(7),1);
    Exit;
  B382:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(395); goto B395 end else begin D.Step(390); goto B390 end;
  B390:
    PC := 392;
    D.Enter(31,D.Frame^);
    Exit;
  B392:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v1);
    PC := 395;
    D.Enter(2,D.Frame^);
    Exit;
  B395:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B396, B410, B414, B415, B424, B430, B432, B434, B435, B441, B447, B449, B451, B452, B474, B486, B489, B511, B519, B525, B542, B597, B603, B605, B617, B618, B641, B665, B674, B684, B692;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      396: goto B396;
      410: goto B410;
      414: goto B414;
      415: goto B415;
      424: goto B424;
      430: goto B430;
      432: goto B432;
      434: goto B434;
      435: goto B435;
      441: goto B441;
      447: goto B447;
      449: goto B449;
      451: goto B451;
      452: goto B452;
      474: goto B474;
      486: goto B486;
      489: goto B489;
      511: goto B511;
      519: goto B519;
      525: goto B525;
      542: goto B542;
      597: goto B597;
      603: goto B603;
      605: goto B605;
      617: goto B617;
      618: goto B618;
      641: goto B641;
      665: goto B665;
      674: goto B674;
      684: goto B684;
      692: goto B692;
    else D.Trap('invalid continuation') end;
  B396:
    D.Reserve(10);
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
    D.Words[D.Global(3)] := 1;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    PC := 410;
    D.Enter(33,D.Frame^);
    Exit;
  B410:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(415); goto B415 end else begin D.Step(414); goto B414 end;
  B414:
    D.ReturnFrame();
    Exit;
  B415:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 424;
    D.Invoke(D.Target(7),3);
    Exit;
  B424:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(435); goto B435 end else begin D.Step(430); goto B430 end;
  B430:
    PC := 432;
    D.Enter(31,D.Frame^);
    Exit;
  B432:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 434;
    D.Enter(2,D.Frame^);
    Exit;
  B434:
    D.ReturnFrame();
    Exit;
  B435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    PC := 441;
    D.Invoke(D.Target(7),5);
    Exit;
  B441:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(452); goto B452 end else begin D.Step(447); goto B447 end;
  B447:
    PC := 449;
    D.Enter(31,D.Frame^);
    Exit;
  B449:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 451;
    D.Enter(2,D.Frame^);
    Exit;
  B451:
    D.ReturnFrame();
    Exit;
  B452:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := v4 and (1);
    v6 := Ord(v5 <> 0);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := Ord(v8 <= v10);
    if v11=0 then begin D.Step(674); goto B674 end else begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(665); goto B665 end else begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(542); goto B542 end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(519); goto B519 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(525); goto B525 end;
  B519:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v8);
    begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := LongInt(Int64(v4) * (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v11) + (2));
    v13 := D.Words[D.Check(D.Frame^+11)];
    if (v13<0) or (v13>255) then D.Trap('range');
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Check(Int64(v14)+32);
    v16 := LongInt(Int64(v15) - (1));
    v17 := SarLongInt(v16,5 and 31);
    D.Words[D.Check(Int64(v12)+(v13))] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := LongInt(Int64(v19) + (258));
    v21 := D.Words[D.Check(D.Frame^+11)];
    if (v21<0) or (v21>255) then D.Trap('range');
    v22 := LongInt(Int64(v20) + (v21));
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := LongInt(Int64(v24) + (2));
    v26 := D.Words[D.Check(D.Frame^+11)];
    if (v26<0) or (v26>255) then D.Trap('range');
    v27 := D.Words[D.Check(Int64(v25)+(v26))];
    D.ResultWord(v22);
    D.ResultWord(v27);
    PC := 597;
    D.Invoke(D.Target(8),4);
    Exit;
  B597:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(618); goto B618 end else begin D.Step(603); goto B603 end;
  B603:
    PC := 605;
    D.Enter(32,D.Frame^);
    Exit;
  B605:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    PC := 617;
    D.Enter(2,D.Frame^);
    Exit;
  B617:
    D.ReturnFrame();
    Exit;
  B618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (258));
    v4 := D.Words[D.Check(D.Frame^+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Words[D.Check(D.Frame^+11)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    D.ResultWord(v5);
    D.ResultWord(v10);
    PC := 641;
    D.Invoke(D.Target(6),3);
    Exit;
  B641:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (258));
    v4 := D.Words[D.Check(D.Frame^+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+18)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.BitTransfer(False);
    begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(474); goto B474 end else begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 684;
    D.Invoke(D.Target(6),6);
    Exit;
  B684:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 692;
    D.Invoke(D.Target(8),5);
    Exit;
  B692:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B696, B736, B741, B748, B759;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      696: goto B696;
      736: goto B736;
      741: goto B741;
      748: goto B748;
      759: goto B759;
    else D.Trap('invalid continuation') end;
  B696:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (258));
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := LongInt(Int64(v9) + (258));
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    v15 := LongInt(Int64(v14) + (2));
    v16 := D.Words[D.Check(D.Frame^+5)];
    if (v16<0) or (v16>255) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v15)+(v16))];
    D.Words[D.Check(D.Frame^+9)] := v17;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(759); goto B759 end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(759); goto B759 end else begin D.Step(748); goto B748 end;
  B748:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(736); goto B736 end;
  B759:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B763, B781, B791, B795, B800, B802, B803, B812, B826, B840, B843, B848, B875, B889, B906, B923, B927, B929, B938, B943, B952, B963, B969, B971, B972, B989, B1002, B1016, B1026, B1073, B1094, B1103, B1110, B1116, B1118, B1126;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      763: goto B763;
      781: goto B781;
      791: goto B791;
      795: goto B795;
      800: goto B800;
      802: goto B802;
      803: goto B803;
      812: goto B812;
      826: goto B826;
      840: goto B840;
      843: goto B843;
      848: goto B848;
      875: goto B875;
      889: goto B889;
      906: goto B906;
      923: goto B923;
      927: goto B927;
      929: goto B929;
      938: goto B938;
      943: goto B943;
      952: goto B952;
      963: goto B963;
      969: goto B969;
      971: goto B971;
      972: goto B972;
      989: goto B989;
      1002: goto B1002;
      1016: goto B1016;
      1026: goto B1026;
      1073: goto B1073;
      1094: goto B1094;
      1103: goto B1103;
      1110: goto B1110;
      1116: goto B1116;
      1118: goto B1118;
      1126: goto B1126;
    else D.Trap('invalid continuation') end;
  B763:
    D.Reserve(11);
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
    v8 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Global(2)];
    v11 := Ord(v9 <> v10);
    if v11=0 then begin D.ResultWord(0); begin D.Step(795); goto B795 end end else begin D.Step(781); goto B781 end;
  B781:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(795); goto B795 end end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(795); goto B795 end;
  B795:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(803); goto B803 end else begin D.Step(800); goto B800 end;
  B800:
    PC := 802;
    D.Enter(30,D.Frame^);
    Exit;
  B802:
    D.ReturnFrame();
    Exit;
  B803:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(0);
    PC := 812;
    D.Invoke(D.Target(6),6);
    Exit;
  B812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(952); goto B952 end else begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(943); goto B943 end else begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(843); goto B843 end;
  B843:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(875); goto B875 end else begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v10,v11)];
    v13 := LongInt(Int64(v8) * (v12));
    v14 := LongInt(Int64(v4) + (v13));
    D.Words[D.Check(D.Frame^+11)] := v14;
    begin D.Step(943); goto B943 end;
  B875:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(938); goto B938 end else begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(938); goto B938 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := Ord(v4 = v8);
    if v9=0 then begin D.Step(938); goto B938 end else begin D.Step(923); goto B923 end;
  B923:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 927;
    D.Enter(34,D.Frame^);
    Exit;
  B927:
    v1 := D.Argument();
    if v1=0 then begin D.Step(938); goto B938 end else begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    begin D.Step(943); goto B943 end;
  B938:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(843); goto B843 end;
  B943:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(826); goto B826 end else begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 963;
    D.Invoke(D.Target(8),4);
    Exit;
  B963:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(972); goto B972 end else begin D.Step(969); goto B969 end;
  B969:
    PC := 971;
    D.Enter(32,D.Frame^);
    Exit;
  B971:
    D.ReturnFrame();
    Exit;
  B972:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(Int64(v2)+31);
    v4 := SarLongInt(v3,5 and 31);
    D.Words[D.Check(Int64(v1)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(v7);
    PC := 989;
    D.Invoke(D.Target(6),6);
    Exit;
  B989:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1103); goto B1103 end else begin D.Step(1002); goto B1002 end;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := LongInt(Int64(v4) * (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (258));
    v15 := D.Words[D.Check(D.Frame^+8)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v14)+(v15))];
    v17 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v16);
    D.ResultWord(0);
    D.ResultWord(v17);
    D.BitTransfer(False);
    v18 := D.Words[D.Check(D.Frame^+13)];
    v19 := D.Words[D.Check(Int64(v18)+18)];
    v20 := D.Words[D.Check(D.Frame^+8)];
    if (v20<0) or (v20>255) then D.Trap('range');
    v21 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v19)+(v20))] := v21;
    v22 := D.Words[D.Check(D.Frame^+12)];
    v23 := D.Words[D.Check(D.Frame^+11)];
    v24 := LongInt(Int64(v22) + (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    begin D.Step(1094); goto B1094 end;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+18)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    D.Words[D.Check(Int64(v2)+(v3))] := v9;
    begin D.Step(1094); goto B1094 end;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1002); goto B1002 end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1110;
    D.Invoke(D.Target(7),4);
    Exit;
  B1110:
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1116); goto B1116 end;
  B1116:
    PC := 1118;
    D.Enter(31,D.Frame^);
    Exit;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1126;
    D.Invoke(D.Target(8),5);
    Exit;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1130, B1140, B1150, B1154, B1159, B1161, B1162;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1130: goto B1130;
      1140: goto B1140;
      1150: goto B1150;
      1154: goto B1154;
      1159: goto B1159;
      1161: goto B1161;
      1162: goto B1162;
    else D.Trap('invalid continuation') end;
  B1130:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(2)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.ResultWord(0); begin D.Step(1154); goto B1154 end end else begin D.Step(1140); goto B1140 end;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1154); goto B1154 end end else begin D.Step(1150); goto B1150 end;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1162); goto B1162 end else begin D.Step(1159); goto B1159 end;
  B1159:
    PC := 1161;
    D.Enter(30,D.Frame^);
    Exit;
  B1161:
    D.ReturnFrame();
    Exit;
  B1162:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1163, B1173, B1183, B1187, B1192, B1194, B1195;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1163: goto B1163;
      1173: goto B1173;
      1183: goto B1183;
      1187: goto B1187;
      1192: goto B1192;
      1194: goto B1194;
      1195: goto B1195;
    else D.Trap('invalid continuation') end;
  B1163:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(2)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.ResultWord(0); begin D.Step(1187); goto B1187 end end else begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1187); goto B1187 end end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1195); goto B1195 end else begin D.Step(1192); goto B1192 end;
  B1192:
    PC := 1194;
    D.Enter(30,D.Frame^);
    Exit;
  B1194:
    D.ReturnFrame();
    Exit;
  B1195:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1196, B1205, B1215, B1221, B1225, B1230, B1232, B1233, B1238, B1243, B1248, B1250, B1251;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1196: goto B1196;
      1205: goto B1205;
      1215: goto B1215;
      1221: goto B1221;
      1225: goto B1225;
      1230: goto B1230;
      1232: goto B1232;
      1233: goto B1233;
      1238: goto B1238;
      1243: goto B1243;
      1248: goto B1248;
      1250: goto B1250;
      1251: goto B1251;
    else D.Trap('invalid continuation') end;
  B1196:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1225); goto B1225 end end else begin D.Step(1205); goto B1205 end;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1225); goto B1225 end end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1225); goto B1225 end end else begin D.Step(1221); goto B1221 end;
  B1221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1233); goto B1233 end else begin D.Step(1230); goto B1230 end;
  B1230:
    PC := 1232;
    D.Enter(30,D.Frame^);
    Exit;
  B1232:
    D.ReturnFrame();
    Exit;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1243); goto B1243 end end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v1 < v4);
    D.ResultWord(v5);
    begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1248); goto B1248 end;
  B1248:
    PC := 1250;
    D.Enter(29,D.Frame^);
    Exit;
  B1250:
    D.ReturnFrame();
    Exit;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1256, B1265, B1275, B1279, B1284, B1286, B1287, B1292, B1297, B1302, B1304, B1305;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1256: goto B1256;
      1265: goto B1265;
      1275: goto B1275;
      1279: goto B1279;
      1284: goto B1284;
      1286: goto B1286;
      1287: goto B1287;
      1292: goto B1292;
      1297: goto B1297;
      1302: goto B1302;
      1304: goto B1304;
      1305: goto B1305;
    else D.Trap('invalid continuation') end;
  B1256:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1279); goto B1279 end end else begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1279); goto B1279 end end else begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1279); goto B1279 end;
  B1279:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1284); goto B1284 end;
  B1284:
    PC := 1286;
    D.Enter(30,D.Frame^);
    Exit;
  B1286:
    D.ReturnFrame();
    Exit;
  B1287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1297); goto B1297 end end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v1 < v4);
    D.ResultWord(v5);
    begin D.Step(1297); goto B1297 end;
  B1297:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1302); goto B1302 end;
  B1302:
    PC := 1304;
    D.Enter(29,D.Frame^);
    Exit;
  B1304:
    D.ReturnFrame();
    Exit;
  B1305:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+8)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1310, B1319, B1329, B1333, B1338, B1340, B1341;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1310: goto B1310;
      1319: goto B1319;
      1329: goto B1329;
      1333: goto B1333;
      1338: goto B1338;
      1340: goto B1340;
      1341: goto B1341;
    else D.Trap('invalid continuation') end;
  B1310:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1333); goto B1333 end end else begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1333); goto B1333 end end else begin D.Step(1329); goto B1329 end;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1341); goto B1341 end else begin D.Step(1338); goto B1338 end;
  B1338:
    PC := 1340;
    D.Enter(30,D.Frame^);
    Exit;
  B1340:
    D.ReturnFrame();
    Exit;
  B1341:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 or (4);
    D.Words[D.Check(Int64(v2)+5)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1348, B1357, B1367, B1371, B1376, B1378, B1379, B1389, B1391, B1392;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1348: goto B1348;
      1357: goto B1357;
      1367: goto B1367;
      1371: goto B1371;
      1376: goto B1376;
      1378: goto B1378;
      1379: goto B1379;
      1389: goto B1389;
      1391: goto B1391;
      1392: goto B1392;
    else D.Trap('invalid continuation') end;
  B1348:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1371); goto B1371 end end else begin D.Step(1357); goto B1357 end;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1371); goto B1371 end end else begin D.Step(1367); goto B1367 end;
  B1367:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1371); goto B1371 end;
  B1371:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1376); goto B1376 end;
  B1376:
    PC := 1378;
    D.Enter(30,D.Frame^);
    Exit;
  B1378:
    D.ReturnFrame();
    Exit;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v1 <= v4);
    D.Words[D.Global(3)] := v5;
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1392); goto B1392 end else begin D.Step(1389); goto B1389 end;
  B1389:
    PC := 1391;
    D.Enter(29,D.Frame^);
    Exit;
  B1391:
    D.ReturnFrame();
    Exit;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+10)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1397, B1406, B1416, B1420, B1425, B1427, B1428, B1438, B1440, B1441;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1397: goto B1397;
      1406: goto B1406;
      1416: goto B1416;
      1420: goto B1420;
      1425: goto B1425;
      1427: goto B1427;
      1428: goto B1428;
      1438: goto B1438;
      1440: goto B1440;
      1441: goto B1441;
    else D.Trap('invalid continuation') end;
  B1397:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1420); goto B1420 end end else begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1420); goto B1420 end end else begin D.Step(1416); goto B1416 end;
  B1416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1428); goto B1428 end else begin D.Step(1425); goto B1425 end;
  B1425:
    PC := 1427;
    D.Enter(30,D.Frame^);
    Exit;
  B1427:
    D.ReturnFrame();
    Exit;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := Ord(v1 >= v4);
    D.Words[D.Global(3)] := v5;
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1438); goto B1438 end;
  B1438:
    PC := 1440;
    D.Enter(29,D.Frame^);
    Exit;
  B1440:
    D.ReturnFrame();
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+11)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1446, B1452, B1462, B1466, B1471, B1473, B1475;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1446: goto B1446;
      1452: goto B1452;
      1462: goto B1462;
      1466: goto B1466;
      1471: goto B1471;
      1473: goto B1473;
      1475: goto B1475;
    else D.Trap('invalid continuation') end;
  B1446:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1466); goto B1466 end end else begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1466); goto B1466 end end else begin D.Step(1462); goto B1462 end;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1475); goto B1475 end else begin D.Step(1471); goto B1471 end;
  B1471:
    PC := 1473;
    D.Enter(30,D.Frame^);
    Exit;
  B1473:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1479, B1485, B1495, B1499, B1504, B1506, B1508;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1479: goto B1479;
      1485: goto B1485;
      1495: goto B1495;
      1499: goto B1499;
      1504: goto B1504;
      1506: goto B1506;
      1508: goto B1508;
    else D.Trap('invalid continuation') end;
  B1479:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1499); goto B1499 end end else begin D.Step(1485); goto B1485 end;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1499); goto B1499 end end else begin D.Step(1495); goto B1495 end;
  B1495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1499); goto B1499 end;
  B1499:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1508); goto B1508 end else begin D.Step(1504); goto B1504 end;
  B1504:
    PC := 1506;
    D.Enter(30,D.Frame^);
    Exit;
  B1506:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1512, B1518, B1528, B1532, B1537, B1539, B1541;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1512: goto B1512;
      1518: goto B1518;
      1528: goto B1528;
      1532: goto B1532;
      1537: goto B1537;
      1539: goto B1539;
      1541: goto B1541;
    else D.Trap('invalid continuation') end;
  B1512:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1532); goto B1532 end end else begin D.Step(1518); goto B1518 end;
  B1518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1532); goto B1532 end end else begin D.Step(1528); goto B1528 end;
  B1528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1532); goto B1532 end;
  B1532:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1537); goto B1537 end;
  B1537:
    PC := 1539;
    D.Enter(30,D.Frame^);
    Exit;
  B1539:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1541:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1545, B1551, B1561, B1565, B1570, B1572, B1574;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1545: goto B1545;
      1551: goto B1551;
      1561: goto B1561;
      1565: goto B1565;
      1570: goto B1570;
      1572: goto B1572;
      1574: goto B1574;
    else D.Trap('invalid continuation') end;
  B1545:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1565); goto B1565 end end else begin D.Step(1551); goto B1551 end;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1565); goto B1565 end end else begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1565); goto B1565 end;
  B1565:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1570); goto B1570 end;
  B1570:
    PC := 1572;
    D.Enter(30,D.Frame^);
    Exit;
  B1572:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1578, B1584, B1594, B1598, B1603, B1605, B1607;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1578: goto B1578;
      1584: goto B1584;
      1594: goto B1594;
      1598: goto B1598;
      1603: goto B1603;
      1605: goto B1605;
      1607: goto B1607;
    else D.Trap('invalid continuation') end;
  B1578:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1598); goto B1598 end end else begin D.Step(1584); goto B1584 end;
  B1584:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1598); goto B1598 end end else begin D.Step(1594); goto B1594 end;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1598); goto B1598 end;
  B1598:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1607); goto B1607 end else begin D.Step(1603); goto B1603 end;
  B1603:
    PC := 1605;
    D.Enter(30,D.Frame^);
    Exit;
  B1605:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1611, B1617, B1627, B1631, B1636, B1638, B1640;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1611: goto B1611;
      1617: goto B1617;
      1627: goto B1627;
      1631: goto B1631;
      1636: goto B1636;
      1638: goto B1638;
      1640: goto B1640;
    else D.Trap('invalid continuation') end;
  B1611:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1631); goto B1631 end end else begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1631); goto B1631 end end else begin D.Step(1627); goto B1627 end;
  B1627:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1631); goto B1631 end;
  B1631:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1636); goto B1636 end;
  B1636:
    PC := 1638;
    D.Enter(30,D.Frame^);
    Exit;
  B1638:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1644, B1650, B1660, B1664, B1669, B1671, B1673;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1644: goto B1644;
      1650: goto B1650;
      1660: goto B1660;
      1664: goto B1664;
      1669: goto B1669;
      1671: goto B1671;
      1673: goto B1673;
    else D.Trap('invalid continuation') end;
  B1644:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1664); goto B1664 end end else begin D.Step(1650); goto B1650 end;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1664); goto B1664 end end else begin D.Step(1660); goto B1660 end;
  B1660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1673); goto B1673 end else begin D.Step(1669); goto B1669 end;
  B1669:
    PC := 1671;
    D.Enter(30,D.Frame^);
    Exit;
  B1671:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1677, B1683, B1693, B1697, B1702, B1704, B1706;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1677: goto B1677;
      1683: goto B1683;
      1693: goto B1693;
      1697: goto B1697;
      1702: goto B1702;
      1704: goto B1704;
      1706: goto B1706;
    else D.Trap('invalid continuation') end;
  B1677:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1697); goto B1697 end end else begin D.Step(1683); goto B1683 end;
  B1683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1697); goto B1697 end end else begin D.Step(1693); goto B1693 end;
  B1693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1697); goto B1697 end;
  B1697:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1706); goto B1706 end else begin D.Step(1702); goto B1702 end;
  B1702:
    PC := 1704;
    D.Enter(30,D.Frame^);
    Exit;
  B1704:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (1);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1712, B1722, B1732, B1736, B1741, B1743, B1744, B1749, B1750, B1767, B1781, B1782, B1834, B1835, B1843, B1850, B1858, B1869, B1890, B1902, B1926;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1712: goto B1712;
      1722: goto B1722;
      1732: goto B1732;
      1736: goto B1736;
      1741: goto B1741;
      1743: goto B1743;
      1744: goto B1744;
      1749: goto B1749;
      1750: goto B1750;
      1767: goto B1767;
      1781: goto B1781;
      1782: goto B1782;
      1834: goto B1834;
      1835: goto B1835;
      1843: goto B1843;
      1850: goto B1850;
      1858: goto B1858;
      1869: goto B1869;
      1890: goto B1890;
      1902: goto B1902;
      1926: goto B1926;
    else D.Trap('invalid continuation') end;
  B1712:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(2)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.ResultWord(0); begin D.Step(1736); goto B1736 end end else begin D.Step(1722); goto B1722 end;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1736); goto B1736 end end else begin D.Step(1732); goto B1732 end;
  B1732:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1736); goto B1736 end;
  B1736:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1741); goto B1741 end;
  B1741:
    PC := 1743;
    D.Enter(30,D.Frame^);
    Exit;
  B1743:
    D.ReturnFrame();
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1750); goto B1750 end else begin D.Step(1749); goto B1749 end;
  B1749:
    D.ReturnFrame();
    Exit;
  B1750:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Cardinal(v4) shl (5 and 31));
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v8) * (v10));
    D.ResultWord(v6);
    D.ResultWord(v11);
    PC := 1767;
    D.Invoke(D.Target(6),3);
    Exit;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1781); goto B1781 end;
  B1781:
    D.ReturnFrame();
    Exit;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+16)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := D.Words[D.Check(Int64(v10)+17)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (v12<0) or (v12>255) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v11,v12)];
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+16)];
    v15 := D.Words[D.Check(Int64(v14)+15)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    if (v16<0) or (v16>255) then D.Trap('range');
    v17 := D.Bytes[D.ByteIndex(v15,v16)];
    D.Words[D.Check(D.Frame^+9)] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+12)] := v18;
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := Ord(v19 >= v21);
    if v22=0 then begin D.Step(1835); goto B1835 end else begin D.Step(1834); goto B1834 end;
  B1834:
    D.ReturnFrame();
    Exit;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6=0 then begin D.Step(1850); goto B1850 end else begin D.Step(1843); goto B1843 end;
  B1843:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+12)] := v6;
    begin D.Step(1850); goto B1850 end;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(1869); goto B1869 end else begin D.Step(1858); goto B1858 end;
  B1858:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) * (v6));
    D.Words[D.Check(D.Frame^+10)] := v7;
    begin D.Step(1890); goto B1890 end;
  B1869:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := LongInt(Int64(v3) - (v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := LongInt(Int64(v10) * (v11));
    v13 := LongInt(Int64(v1) + (v12));
    D.Words[D.Check(D.Frame^+11)] := v13;
    begin D.Step(1890); goto B1890 end;
  B1890:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1902); goto B1902 end;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Check(D.Frame^+10);
    v7 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v6)],v7);
    v8 := D.Check(D.Frame^+11);
    v9 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+16)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(1902); goto B1902 end else begin D.Step(1926); goto B1926 end;
  B1926:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B1927, B1942, B1946, B1948, B1960;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1927: goto B1927;
      1942: goto B1942;
      1946: goto B1946;
      1948: goto B1948;
      1960: goto B1960;
    else D.Trap('invalid continuation') end;
  B1927:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(1960); goto B1960 end else begin D.Step(1942); goto B1942 end;
  B1942:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1948); goto B1948 end else begin D.Step(1946); goto B1946 end;
  B1946:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1948:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1942); goto B1942 end else begin D.Step(1960); goto B1960 end;
  B1960:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1962, B1976, B1986, B1990, B1995, B1997, B1998, B2003, B2004, B2032, B2051, B2055, B2058, B2073, B2075, B2081, B2084, B2098, B2103, B2107, B2109, B2122, B2123, B2144, B2195, B2200, B2209, B2214, B2225, B2233, B2244, B2251, B2260, B2265, B2280, B2288, B2299, B2332, B2353, B2376, B2382, B2384, B2394, B2415, B2487, B2522;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      1962: goto B1962;
      1976: goto B1976;
      1986: goto B1986;
      1990: goto B1990;
      1995: goto B1995;
      1997: goto B1997;
      1998: goto B1998;
      2003: goto B2003;
      2004: goto B2004;
      2032: goto B2032;
      2051: goto B2051;
      2055: goto B2055;
      2058: goto B2058;
      2073: goto B2073;
      2075: goto B2075;
      2081: goto B2081;
      2084: goto B2084;
      2098: goto B2098;
      2103: goto B2103;
      2107: goto B2107;
      2109: goto B2109;
      2122: goto B2122;
      2123: goto B2123;
      2144: goto B2144;
      2195: goto B2195;
      2200: goto B2200;
      2209: goto B2209;
      2214: goto B2214;
      2225: goto B2225;
      2233: goto B2233;
      2244: goto B2244;
      2251: goto B2251;
      2260: goto B2260;
      2265: goto B2265;
      2280: goto B2280;
      2288: goto B2288;
      2299: goto B2299;
      2332: goto B2332;
      2353: goto B2353;
      2376: goto B2376;
      2382: goto B2382;
      2384: goto B2384;
      2394: goto B2394;
      2415: goto B2415;
      2487: goto B2487;
      2522: goto B2522;
    else D.Trap('invalid continuation') end;
  B1962:
    D.Reserve(21);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+23)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(2)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.ResultWord(0); begin D.Step(1990); goto B1990 end end else begin D.Step(1976); goto B1976 end;
  B1976:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1990); goto B1990 end end else begin D.Step(1986); goto B1986 end;
  B1986:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(1990); goto B1990 end;
  B1990:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1998); goto B1998 end else begin D.Step(1995); goto B1995 end;
  B1995:
    PC := 1997;
    D.Enter(30,D.Frame^);
    Exit;
  B1997:
    D.ReturnFrame();
    Exit;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2004); goto B2004 end else begin D.Step(2003); goto B2003 end;
  B2003:
    D.ReturnFrame();
    Exit;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := LongInt(Int64(v14) * (v15));
    v17 := LongInt(Int64(v10) + (v16));
    D.Words[D.Check(D.Frame^+21)] := v17;
    v18 := D.Words[D.Check(D.Frame^+23)];
    D.ResultWord(v18);
    D.ResultWord(8);
    PC := 2032;
    D.Invoke(D.Target(6),5);
    Exit;
  B2032:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+16)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+24)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2051); goto B2051 end;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+21)];
    D.ResultWord(v1);
    PC := 2055;
    D.Enter(35,D.Frame^);
    Exit;
  B2055:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2084); goto B2084 end else begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.Graphics(2);
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(2075); goto B2075 end else begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    begin D.Step(2075); goto B2075 end;
  B2075:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2084); goto B2084 end else begin D.Step(2081); goto B2081 end;
  B2081:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    begin D.Step(2084); goto B2084 end;
  B2084:
    v1 := D.Check(D.Frame^+21);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+24)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2051); goto B2051 end else begin D.Step(2098); goto B2098 end;
  B2098:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2107); goto B2107 end end else begin D.Step(2103); goto B2103 end;
  B2103:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(2107); goto B2107 end;
  B2107:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2195); goto B2195 end else begin D.Step(2109); goto B2109 end;
  B2109:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2123); goto B2123 end else begin D.Step(2122); goto B2122 end;
  B2122:
    D.ReturnFrame();
    Exit;
  B2123:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 2144;
    D.Invoke(D.Target(8),5);
    Exit;
  B2144:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+24)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+17)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(0);
    v8 := D.Words[D.Check(D.Frame^+24)];
    v9 := D.Words[D.Check(Int64(v8)+16)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v9,v10)] := Byte(0);
    v11 := D.Words[D.Check(D.Frame^+24)];
    v12 := D.Words[D.Check(Int64(v11)+14)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    if (v13<0) or (v13>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v12,v13)] := Byte(0);
    v14 := D.Words[D.Check(D.Frame^+24)];
    v15 := D.Words[D.Check(Int64(v14)+15)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    if (v16<0) or (v16>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v15,v16)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B2195:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 0;
    begin D.Step(2200); goto B2200 end;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>8) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2209); goto B2209 end;
  B2209:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2200); goto B2200 end;
  B2214:
    D.Words[D.Check(D.Frame^+19)] := 1;
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>8) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+20)] := v3;
    begin D.Step(2225); goto B2225 end;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2244); goto B2244 end else begin D.Step(2233); goto B2233 end;
  B2233:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(2225); goto B2225 end;
  B2244:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := SarLongInt(v1,5 and 31);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+18)] := v3;
    begin D.Step(2251); goto B2251 end;
  B2251:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>8) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2260); goto B2260 end;
  B2260:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2251); goto B2251 end;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (31);
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := D.Words[D.Check(D.Frame^+23)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>8) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(D.Frame^+20)] := v6;
    begin D.Step(2280); goto B2280 end;
  B2280:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := v1 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2299); goto B2299 end else begin D.Step(2288); goto B2288 end;
  B2288:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Check(D.Frame^+18);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(2280); goto B2280 end;
  B2299:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Check(Int64(v9)+32);
    v11 := LongInt(Int64(v10) - (1));
    v12 := SarLongInt(v11,5 and 31);
    D.Words[D.Check(D.Frame^+14)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (2));
    v15 := D.Words[D.Check(D.Frame^+4)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v14)+(v15))];
    v17 := Ord(v12 <> v16);
    if v17=0 then begin D.Step(2394); goto B2394 end else begin D.Step(2332); goto B2332 end;
  B2332:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 2353;
    D.Invoke(D.Target(8),5);
    Exit;
  B2353:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (258));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 2376;
    D.Invoke(D.Target(8),4);
    Exit;
  B2376:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2394); goto B2394 end else begin D.Step(2382); goto B2382 end;
  B2382:
    PC := 2384;
    D.Enter(32,D.Frame^);
    Exit;
  B2384:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    D.ReturnFrame();
    Exit;
  B2394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 2415;
    D.Invoke(D.Target(6),3);
    Exit;
  B2415:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+24)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+17)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+24)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+24)];
    v11 := D.Words[D.Check(Int64(v10)+16)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (v12<0) or (v12>255) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+15)];
    D.Bytes[D.ByteIndex(v11,v12)] := Byte(v13);
    v14 := D.Words[D.Check(D.Frame^+24)];
    v15 := D.Words[D.Check(Int64(v14)+15)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    if (v16<0) or (v16>255) then D.Trap('range');
    v17 := D.Words[D.Check(D.Frame^+13)];
    D.Bytes[D.ByteIndex(v15,v16)] := Byte(v17);
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := LongInt(Int64(v21) - (v22));
    v24 := D.Words[D.Check(D.Frame^+16)];
    v25 := LongInt(Int64(v23) - (v24));
    v26 := LongInt(Int64(v25) - (1));
    v27 := D.Words[D.Check(D.Frame^+7)];
    v28 := LongInt(Int64(v26) * (v27));
    v29 := LongInt(Int64(v19) + (v28));
    D.Words[D.Check(D.Frame^+21)] := v29;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v30 := D.Words[D.Check(D.Frame^+13)];
    v31 := LongInt(Int64(v30) - (1));
    D.Words[D.Check(D.Frame^+24)] := v31;
    v32 := Ord(v31 >= 0);
    if v32=0 then begin D.Step(2522); goto B2522 end else begin D.Step(2487); goto B2487 end;
  B2487:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (258));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+21)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.BitTransfer(False);
    v9 := D.Check(D.Frame^+9);
    v10 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v9)],v10);
    v11 := D.Check(D.Frame^+21);
    v12 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v11)],v12);
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+8)] := v14;
    v15 := D.Words[D.Check(D.Frame^+24)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(2487); goto B2487 end else begin D.Step(2522); goto B2522 end;
  B2522:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2523, B2533, B2543, B2547, B2552, B2554, B2555;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2523: goto B2523;
      2533: goto B2533;
      2543: goto B2543;
      2547: goto B2547;
      2552: goto B2552;
      2554: goto B2554;
      2555: goto B2555;
    else D.Trap('invalid continuation') end;
  B2523:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(2)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.ResultWord(0); begin D.Step(2547); goto B2547 end end else begin D.Step(2533); goto B2533 end;
  B2533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2547); goto B2547 end end else begin D.Step(2543); goto B2543 end;
  B2543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(2547); goto B2547 end;
  B2547:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2555); goto B2555 end else begin D.Step(2552); goto B2552 end;
  B2552:
    PC := 2554;
    D.Enter(30,D.Frame^);
    Exit;
  B2554:
    D.ReturnFrame();
    Exit;
  B2555:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2566, B2576, B2586, B2590, B2595, B2597, B2598, B2606, B2607;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2566: goto B2566;
      2576: goto B2576;
      2586: goto B2586;
      2590: goto B2590;
      2595: goto B2595;
      2597: goto B2597;
      2598: goto B2598;
      2606: goto B2606;
      2607: goto B2607;
    else D.Trap('invalid continuation') end;
  B2566:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(2)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.ResultWord(0); begin D.Step(2590); goto B2590 end end else begin D.Step(2576); goto B2576 end;
  B2576:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2590); goto B2590 end end else begin D.Step(2586); goto B2586 end;
  B2586:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(2590); goto B2590 end;
  B2590:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2598); goto B2598 end else begin D.Step(2595); goto B2595 end;
  B2595:
    PC := 2597;
    D.Enter(30,D.Frame^);
    Exit;
  B2597:
    D.ReturnFrame();
    Exit;
  B2598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2607); goto B2607 end else begin D.Step(2606); goto B2606 end;
  B2606:
    D.ReturnFrame();
    Exit;
  B2607:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2617, B2627, B2637, B2641, B2646, B2648, B2649, B2657, B2658;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2617: goto B2617;
      2627: goto B2627;
      2637: goto B2637;
      2641: goto B2641;
      2646: goto B2646;
      2648: goto B2648;
      2649: goto B2649;
      2657: goto B2657;
      2658: goto B2658;
    else D.Trap('invalid continuation') end;
  B2617:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(2)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.ResultWord(0); begin D.Step(2641); goto B2641 end end else begin D.Step(2627); goto B2627 end;
  B2627:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2641); goto B2641 end end else begin D.Step(2637); goto B2637 end;
  B2637:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(2641); goto B2641 end;
  B2641:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2649); goto B2649 end else begin D.Step(2646); goto B2646 end;
  B2646:
    PC := 2648;
    D.Enter(30,D.Frame^);
    Exit;
  B2648:
    D.ReturnFrame();
    Exit;
  B2649:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2658); goto B2658 end else begin D.Step(2657); goto B2657 end;
  B2657:
    D.ReturnFrame();
    Exit;
  B2658:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2668, B2677, B2687, B2691, B2696, B2698, B2700;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2668: goto B2668;
      2677: goto B2677;
      2687: goto B2687;
      2691: goto B2691;
      2696: goto B2696;
      2698: goto B2698;
      2700: goto B2700;
    else D.Trap('invalid continuation') end;
  B2668:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(2691); goto B2691 end end else begin D.Step(2677); goto B2677 end;
  B2677:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2691); goto B2691 end end else begin D.Step(2687); goto B2687 end;
  B2687:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(2691); goto B2691 end;
  B2691:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2700); goto B2700 end else begin D.Step(2696); goto B2696 end;
  B2696:
    PC := 2698;
    D.Enter(30,D.Frame^);
    Exit;
  B2698:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2710, B2719, B2729, B2733, B2738, B2740, B2742, B2750, B2752;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2710: goto B2710;
      2719: goto B2719;
      2729: goto B2729;
      2733: goto B2733;
      2738: goto B2738;
      2740: goto B2740;
      2742: goto B2742;
      2750: goto B2750;
      2752: goto B2752;
    else D.Trap('invalid continuation') end;
  B2710:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(2733); goto B2733 end end else begin D.Step(2719); goto B2719 end;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2733); goto B2733 end end else begin D.Step(2729); goto B2729 end;
  B2729:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(2733); goto B2733 end;
  B2733:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2742); goto B2742 end else begin D.Step(2738); goto B2738 end;
  B2738:
    PC := 2740;
    D.Enter(30,D.Frame^);
    Exit;
  B2740:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2742:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2752); goto B2752 end else begin D.Step(2750); goto B2750 end;
  B2750:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2752:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2761, B2770, B2780, B2784, B2789, B2791, B2793, B2801, B2805;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2761: goto B2761;
      2770: goto B2770;
      2780: goto B2780;
      2784: goto B2784;
      2789: goto B2789;
      2791: goto B2791;
      2793: goto B2793;
      2801: goto B2801;
      2805: goto B2805;
    else D.Trap('invalid continuation') end;
  B2761:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(2784); goto B2784 end end else begin D.Step(2770); goto B2770 end;
  B2770:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2784); goto B2784 end end else begin D.Step(2780); goto B2780 end;
  B2780:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(2784); goto B2784 end;
  B2784:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2793); goto B2793 end else begin D.Step(2789); goto B2789 end;
  B2789:
    PC := 2791;
    D.Enter(30,D.Frame^);
    Exit;
  B2791:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (1);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2805); goto B2805 end else begin D.Step(2801); goto B2801 end;
  B2801:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B2805:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2814, B2855, B2858, B2885, B2896, B2901, B2903, B2906, B2919, B2936, B2951, B2961, B2968, B2978, B2980, B2989, B2991, B2994, B3020, B3036, B3056, B3060, B3080, B3094, B3096, B3111, B3140, B3142, B3144, B3156, B3169;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2814: goto B2814;
      2855: goto B2855;
      2858: goto B2858;
      2885: goto B2885;
      2896: goto B2896;
      2901: goto B2901;
      2903: goto B2903;
      2906: goto B2906;
      2919: goto B2919;
      2936: goto B2936;
      2951: goto B2951;
      2961: goto B2961;
      2968: goto B2968;
      2978: goto B2978;
      2980: goto B2980;
      2989: goto B2989;
      2991: goto B2991;
      2994: goto B2994;
      3020: goto B3020;
      3036: goto B3036;
      3056: goto B3056;
      3060: goto B3060;
      3080: goto B3080;
      3094: goto B3094;
      3096: goto B3096;
      3111: goto B3111;
      3140: goto B3140;
      3142: goto B3142;
      3144: goto B3144;
      3156: goto B3156;
      3169: goto B3169;
    else D.Trap('invalid continuation') end;
  B2814:
    D.SaveValues();
    D.Reserve(11);
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^-3)] := v2;
    D.ForwardWords(v2,v1,10);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+17)];
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+14)];
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := v12 and (1);
    v14 := Ord(v13=0);
    if v14<>0 then begin D.ResultWord(1); begin D.Step(2858); goto B2858 end end else begin D.Step(2855); goto B2855 end;
  B2855:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(2858); goto B2858 end;
  B2858:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^-3)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^-3)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Check(D.Frame^+18)] := v11;
    v12 := D.Words[D.Check(D.Frame^-2)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+17)];
    v15 := Ord(v13 >= v14);
    if v15<>0 then begin D.ResultWord(1); begin D.Step(2901); goto B2901 end end else begin D.Step(2885); goto B2885 end;
  B2885:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := Ord(v4 <= v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(2901); goto B2901 end end else begin D.Step(2896); goto B2896 end;
  B2896:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(2901); goto B2901 end;
  B2901:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2980); goto B2980 end else begin D.Step(2903); goto B2903 end;
  B2903:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(2919); goto B2919 end else begin D.Step(2906); goto B2906 end;
  B2906:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.Check(Int64(v1)+0)] := v8;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2919:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+20)] := v8;
    v9 := Ord(v2 <= v8);
    if v9=0 then begin D.Step(2978); goto B2978 end else begin D.Step(2936); goto B2936 end;
  B2936:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v5)];
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(2961); goto B2961 end else begin D.Step(2951); goto B2951 end;
  B2951:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(2968); goto B2968 end;
  B2961:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(2968); goto B2968 end;
  B2968:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2936); goto B2936 end else begin D.Step(2978); goto B2978 end;
  B2978:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2980:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 >= v4);
    if v5=0 then begin D.Step(2991); goto B2991 end else begin D.Step(2989); goto B2989 end;
  B2989:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2991:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(3056); goto B3056 end else begin D.Step(2994); goto B2994 end;
  B2994:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdDiv);
    D.Words[D.Check(D.Frame^+16)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(Int64(v9)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+16)];
    v16 := Ord(v14 <= v15);
    if v16=0 then begin D.Step(3036); goto B3036 end else begin D.Step(3020); goto B3020 end;
  B3020:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+0)] := 0;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B3036:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) * (v5));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := LongInt(Int64(v9) - (v10));
    D.Words[D.Check(Int64(v8)+0)] := v11;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3056:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+14)] := v2;
    begin D.Step(3060); goto B3060 end;
  B3060:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+19)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(3096); goto B3096 end else begin D.Step(3080); goto B3080 end;
  B3080:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(3156); goto B3156 end else begin D.Step(3094); goto B3094 end;
  B3094:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3096:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v5 > v7);
    if v8<>0 then begin D.ResultWord(1); begin D.Step(3140); goto B3140 end end else begin D.Step(3111); goto B3111 end;
  B3111:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := LongInt(Int64(v1) - (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    v9 := LongInt(Int64(v5) + (v8));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+19)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v10,v11)];
    v13 := LongInt(Int64(v9) + (v12));
    v14 := D.Words[D.Check(D.Frame^-3)];
    v15 := D.Words[D.Check(Int64(v14)+4)];
    v16 := Ord(v13 > v15);
    D.ResultWord(v16);
    begin D.Step(3140); goto B3140 end;
  B3140:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3144); goto B3144 end else begin D.Step(3142); goto B3142 end;
  B3142:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3144:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+14)] := v6;
    begin D.Step(3156); goto B3156 end;
  B3156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(3060); goto B3060 end else begin D.Step(3169); goto B3169 end;
  B3169:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B3171, B3226, B3231, B3251, B3255, B3257, B3270, B3276, B3281, B3287, B3289, B3327, B3329, B3342, B3348, B3350, B3355, B3362, B3367, B3390, B3392, B3411, B3413, B3417, B3438;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      3171: goto B3171;
      3226: goto B3226;
      3231: goto B3231;
      3251: goto B3251;
      3255: goto B3255;
      3257: goto B3257;
      3270: goto B3270;
      3276: goto B3276;
      3281: goto B3281;
      3287: goto B3287;
      3289: goto B3289;
      3327: goto B3327;
      3329: goto B3329;
      3342: goto B3342;
      3348: goto B3348;
      3350: goto B3350;
      3355: goto B3355;
      3362: goto B3362;
      3367: goto B3367;
      3390: goto B3390;
      3392: goto B3392;
      3411: goto B3411;
      3413: goto B3413;
      3417: goto B3417;
      3438: goto B3438;
    else D.Trap('invalid continuation') end;
  B3171:
    D.SaveValues();
    D.Reserve(9);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (4));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (6));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (3));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(D.Frame^+13)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (3));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := LongInt(Int64(v17) - (4));
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    v21 := v16 and (v20);
    D.Words[D.Check(D.Frame^+14)] := v21;
    v22 := D.Words[D.Check(D.Frame^)];
    v23 := LongInt(Int64(v22) - (3));
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := D.Words[D.Check(Int64(v24)+3)];
    D.Words[D.Check(D.Frame^+16)] := v25;
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := LongInt(Int64(v26) - (3));
    v28 := D.Words[D.Check(Int64(v27)+0)];
    v29 := D.Words[D.Check(Int64(v28)+2)];
    v30 := LongInt(RolDWord(Cardinal(v29),1 and 31));
    D.Words[D.Check(D.Frame^+15)] := v30;
    begin D.Step(3226); goto B3226 end;
  B3226:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(3417); goto B3417 end else begin D.Step(3231); goto B3231 end;
  B3231:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := v1 and not (1);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := v4 and (2);
    v6 := D.Words[D.Check(D.Frame^+16)];
    v7 := v6 and (1);
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord((v8>=0) and (v8<=3));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(3413); goto B3413 end else begin D.Step(3251); goto B3251 end;
  B3251:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3255:
    begin D.Step(3417); goto B3417 end;
  B3257:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.Graphics(2);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    begin D.Step(3270); goto B3270 end;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3257); goto B3257 end else begin D.Step(3276); goto B3276 end;
  B3276:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3342); goto B3342 end else begin D.Step(3281); goto B3281 end;
  B3281:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3342); goto B3342 end else begin D.Step(3287); goto B3287 end;
  B3287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(3289); goto B3289 end;
  B3289:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Global(7)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.Graphics(2);
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+17)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(0);
    D.ResultWord(v15);
    D.Graphics(2);
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := LongInt(Int64(v16) + (v17));
    D.Words[D.Check(D.Frame^+11)] := v18;
    v19 := D.Words[D.Check(D.Frame^-2)];
    v20 := Ord(v18 = v19);
    if v20=0 then begin D.Step(3289); goto B3289 end else begin D.Step(3327); goto B3327 end;
  B3327:
    begin D.Step(3342); goto B3342 end;
  B3329:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.Graphics(2);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    begin D.Step(3342); goto B3342 end;
  B3342:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3329); goto B3329 end else begin D.Step(3348); goto B3348 end;
  B3348:
    begin D.Step(3417); goto B3417 end;
  B3350:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3417); goto B3417 end else begin D.Step(3355); goto B3355 end;
  B3355:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3417); goto B3417 end else begin D.Step(3362); goto B3362 end;
  B3362:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(3367); goto B3367 end;
  B3367:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.Graphics(2);
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^-2)];
    v15 := Ord(v13 = v14);
    if v15=0 then begin D.Step(3367); goto B3367 end else begin D.Step(3390); goto B3390 end;
  B3390:
    begin D.Step(3417); goto B3417 end;
  B3392:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.Graphics(2);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(3392); goto B3392 end else begin D.Step(3411); goto B3411 end;
  B3411:
    begin D.Step(3417); goto B3417 end;
  B3413:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3417:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(3226); goto B3226 end else begin D.Step(3438); goto B3438 end;
  B3438:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3439, B3487, B3492, B3511, B3515, B3532, B3534, B3545, B3551, B3556, B3562, B3564, B3594, B3596, B3607, B3613, B3615, B3626, B3632, B3637, B3644, B3649, B3681, B3683, B3694, B3700, B3702, B3719, B3721, B3725, B3745;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      3439: goto B3439;
      3487: goto B3487;
      3492: goto B3492;
      3511: goto B3511;
      3515: goto B3515;
      3532: goto B3532;
      3534: goto B3534;
      3545: goto B3545;
      3551: goto B3551;
      3556: goto B3556;
      3562: goto B3562;
      3564: goto B3564;
      3594: goto B3594;
      3596: goto B3596;
      3607: goto B3607;
      3613: goto B3613;
      3615: goto B3615;
      3626: goto B3626;
      3632: goto B3632;
      3637: goto B3637;
      3644: goto B3644;
      3649: goto B3649;
      3681: goto B3681;
      3683: goto B3683;
      3694: goto B3694;
      3700: goto B3700;
      3702: goto B3702;
      3719: goto B3719;
      3721: goto B3721;
      3725: goto B3725;
      3745: goto B3745;
    else D.Trap('invalid continuation') end;
  B3439:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (4));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (6));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (3));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (4));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    v17 := v12 and (v16);
    D.Words[D.Check(D.Frame^+13)] := v17;
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := LongInt(Int64(v18) - (3));
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    D.Words[D.Check(D.Frame^+15)] := v21;
    v22 := D.Words[D.Check(D.Frame^)];
    v23 := LongInt(Int64(v22) - (3));
    v24 := D.Words[D.Check(Int64(v23)+0)];
    v25 := D.Words[D.Check(Int64(v24)+2)];
    v26 := LongInt(RolDWord(Cardinal(v25),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v26;
    begin D.Step(3487); goto B3487 end;
  B3487:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(3725); goto B3725 end else begin D.Step(3492); goto B3492 end;
  B3492:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and not (1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^-4)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := v4 and (2);
    v6 := D.Words[D.Check(D.Frame^+15)];
    v7 := v6 and (1);
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord((v8>=0) and (v8<=3));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(3721); goto B3721 end else begin D.Step(3511); goto B3511 end;
  B3511:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3515:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(3515); goto B3515 end else begin D.Step(3532); goto B3532 end;
  B3532:
    begin D.Step(3725); goto B3725 end;
  B3534:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    begin D.Step(3545); goto B3545 end;
  B3545:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(3534); goto B3534 end else begin D.Step(3551); goto B3551 end;
  B3551:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3607); goto B3607 end else begin D.Step(3556); goto B3556 end;
  B3556:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3607); goto B3607 end else begin D.Step(3562); goto B3562 end;
  B3562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(3564); goto B3564 end;
  B3564:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.Graphics(2);
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v15) + (v16));
    D.Words[D.Check(D.Frame^+12)] := v17;
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Words[D.Check(D.Frame^-2)];
    v20 := Ord(v18 = v19);
    if v20=0 then begin D.Step(3564); goto B3564 end else begin D.Step(3594); goto B3594 end;
  B3594:
    begin D.Step(3607); goto B3607 end;
  B3596:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    begin D.Step(3607); goto B3607 end;
  B3607:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3596); goto B3596 end else begin D.Step(3613); goto B3613 end;
  B3613:
    begin D.Step(3725); goto B3725 end;
  B3615:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    begin D.Step(3626); goto B3626 end;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3615); goto B3615 end else begin D.Step(3632); goto B3632 end;
  B3632:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3694); goto B3694 end else begin D.Step(3637); goto B3637 end;
  B3637:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(3694); goto B3694 end else begin D.Step(3644); goto B3644 end;
  B3644:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(3649); goto B3649 end;
  B3649:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.BitTransfer(False);
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := D.Words[D.Global(5)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := LongInt(Int64(v16) - (v17));
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(v18);
    D.BitTransfer(False);
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := LongInt(Int64(v19) + (v20));
    D.Words[D.Check(D.Frame^+11)] := v21;
    v22 := D.Words[D.Check(D.Frame^-2)];
    v23 := Ord(v21 = v22);
    if v23=0 then begin D.Step(3649); goto B3649 end else begin D.Step(3681); goto B3681 end;
  B3681:
    begin D.Step(3694); goto B3694 end;
  B3683:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    begin D.Step(3694); goto B3694 end;
  B3694:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(3683); goto B3683 end else begin D.Step(3700); goto B3700 end;
  B3700:
    begin D.Step(3725); goto B3725 end;
  B3702:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(3702); goto B3702 end else begin D.Step(3719); goto B3719 end;
  B3719:
    begin D.Step(3725); goto B3725 end;
  B3721:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B3725:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(3487); goto B3487 end else begin D.Step(3745); goto B3745 end;
  B3745:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3746, B3754, B3755, B3795, B3801, B3806, B3825, B3828, B3830, B3848, B3867, B3868, B3873, B3892, B3895, B3897, B3901, B3903, B3919, B3938;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      3746: goto B3746;
      3754: goto B3754;
      3755: goto B3755;
      3795: goto B3795;
      3801: goto B3801;
      3806: goto B3806;
      3825: goto B3825;
      3828: goto B3828;
      3830: goto B3830;
      3848: goto B3848;
      3867: goto B3867;
      3868: goto B3868;
      3873: goto B3873;
      3892: goto B3892;
      3895: goto B3895;
      3897: goto B3897;
      3901: goto B3901;
      3903: goto B3903;
      3919: goto B3919;
      3938: goto B3938;
    else D.Trap('invalid continuation') end;
  B3746:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(3755); goto B3755 end else begin D.Step(3754); goto B3754 end;
  B3754:
    D.ReturnFrame();
    Exit;
  B3755:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (6));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) - (3));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) - (4));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := v8 and (v12);
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := LongInt(Int64(v14) - (3));
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    D.Words[D.Check(D.Frame^+12)] := v17;
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := LongInt(Int64(v18) - (3));
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := LongInt(RolDWord(Cardinal(v21),1 and 31));
    D.Words[D.Check(D.Frame^+11)] := v22;
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := LongInt(Int64(v23) - (3));
    v25 := D.Words[D.Check(Int64(v24)+0)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    if v26=0 then begin D.Step(3868); goto B3868 end else begin D.Step(3795); goto B3795 end;
  B3795:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    begin D.Step(3801); goto B3801 end;
  B3801:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(3848); goto B3848 end else begin D.Step(3806); goto B3806 end;
  B3806:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and not (1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := v4 and (2);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := v6 and (1);
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := Ord(v8 = 1);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(3828); goto B3828 end end else begin D.Step(3825); goto B3825 end;
  B3825:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(3828); goto B3828 end;
  B3828:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3848); goto B3848 end else begin D.Step(3830); goto B3830 end;
  B3830:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Global(7)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.Graphics(2);
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+13)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.Step(3830); goto B3830 end else begin D.Step(3848); goto B3848 end;
  B3848:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(3801); goto B3801 end else begin D.Step(3867); goto B3867 end;
  B3867:
    D.ReturnFrame();
    Exit;
  B3868:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(3919); goto B3919 end else begin D.Step(3873); goto B3873 end;
  B3873:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and not (1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := v4 and (2);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := v6 and (1);
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := Ord(v8 = 1);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(3895); goto B3895 end end else begin D.Step(3892); goto B3892 end;
  B3892:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 3);
    D.ResultWord(v2);
    begin D.Step(3895); goto B3895 end;
  B3895:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3901); goto B3901 end else begin D.Step(3897); goto B3897 end;
  B3897:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3903); goto B3903 end;
  B3901:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(3903); goto B3903 end;
  B3903:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(3903); goto B3903 end else begin D.Step(3919); goto B3919 end;
  B3919:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(RorDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(3868); goto B3868 end else begin D.Step(3938); goto B3938 end;
  B3938:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3939, B3955, B3965, B3969, B3974, B3976, B3979, B3991, B4014, B4016, B4018, B4021, B4042, B4052, B4055, B4070, B4087, B4090, B4153, B4207, B4250, B4255, B4259, B4267, B4305, B4311, B4323, B4329, B4348, B4360, B4369, B4394, B4403, B4406, B4449, B4455, B4461, B4472, B4488, B4494, B4505, B4511, B4519, B4533, B4544, B4559, B4571, B4577, B4604, B4608, B4635, B4637, B4667, B4677, B4680;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36: LongInt;
  begin
    case PC of
      3939: goto B3939;
      3955: goto B3955;
      3965: goto B3965;
      3969: goto B3969;
      3974: goto B3974;
      3976: goto B3976;
      3979: goto B3979;
      3991: goto B3991;
      4014: goto B4014;
      4016: goto B4016;
      4018: goto B4018;
      4021: goto B4021;
      4042: goto B4042;
      4052: goto B4052;
      4055: goto B4055;
      4070: goto B4070;
      4087: goto B4087;
      4090: goto B4090;
      4153: goto B4153;
      4207: goto B4207;
      4250: goto B4250;
      4255: goto B4255;
      4259: goto B4259;
      4267: goto B4267;
      4305: goto B4305;
      4311: goto B4311;
      4323: goto B4323;
      4329: goto B4329;
      4348: goto B4348;
      4360: goto B4360;
      4369: goto B4369;
      4394: goto B4394;
      4403: goto B4403;
      4406: goto B4406;
      4449: goto B4449;
      4455: goto B4455;
      4461: goto B4461;
      4472: goto B4472;
      4488: goto B4488;
      4494: goto B4494;
      4505: goto B4505;
      4511: goto B4511;
      4519: goto B4519;
      4533: goto B4533;
      4544: goto B4544;
      4559: goto B4559;
      4571: goto B4571;
      4577: goto B4577;
      4604: goto B4604;
      4608: goto B4608;
      4635: goto B4635;
      4637: goto B4637;
      4667: goto B4667;
      4677: goto B4677;
      4680: goto B4680;
    else D.Trap('invalid continuation') end;
  B3939:
    D.SaveValues();
    D.Reserve(23);
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    D.Words[D.Check(D.Frame^+23)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3969); goto B3969 end end else begin D.Step(3955); goto B3955 end;
  B3955:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 610692724);
    if v3=0 then begin D.ResultWord(0); begin D.Step(3969); goto B3969 end end else begin D.Step(3965); goto B3965 end;
  B3965:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(3969); goto B3969 end;
  B3969:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3979); goto B3979 end else begin D.Step(3974); goto B3974 end;
  B3974:
    PC := 3976;
    D.Enter(30,D.Frame^);
    Exit;
  B3976:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B3979:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Check(D.Frame^-1);
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    Dec(D.Words[D.Check(v3)],v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6=0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(4016); goto B4016 end end else begin D.Step(3991); goto B3991 end;
  B3991:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^-2);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Check(D.Frame^+5);
    v10 := D.Check(D.Frame^+4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4014;
    D.Enter(36,D.Frame^);
    Exit;
  B4014:
    D.Release(3);
    begin D.Step(4016); goto B4016 end;
  B4016:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4021); goto B4021 end else begin D.Step(4018); goto B4018 end;
  B4018:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B4021:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    D.Words[D.Check(D.Frame^+23)] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := Ord(v5 <> 2147483520);
    D.Words[D.Check(D.Frame^+12)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^-3)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := Ord(v7 < v9);
    if v10=0 then begin D.Step(4052); goto B4052 end else begin D.Step(4042); goto B4042 end;
  B4042:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+21)] := v4;
    begin D.Step(4055); goto B4055 end;
  B4052:
    D.Words[D.Check(D.Frame^+21)] := 0;
    begin D.Step(4055); goto B4055 end;
  B4055:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^-3)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := Ord(v4 > v9);
    if v10=0 then begin D.Step(4087); goto B4087 end else begin D.Step(4070); goto B4070 end;
  B4070:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Check(D.Frame^-3)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(D.Frame^+22)] := v10;
    begin D.Step(4090); goto B4090 end;
  B4087:
    D.Words[D.Check(D.Frame^+22)] := 0;
    begin D.Step(4090); goto B4090 end;
  B4090:
    v1 := D.Words[D.Check(D.Frame^-4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^-4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := D.Words[D.Check(D.Frame^-3)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v6) - (v10));
    D.Words[D.Check(D.Frame^-1)] := v11;
    v12 := D.Words[D.Check(D.Frame^-2)];
    v13 := D.Words[D.Check(D.Frame^-3)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.Check(D.Frame^+17)] := v15;
    v16 := D.Words[D.Check(D.Frame^-1)];
    v17 := D.Words[D.Check(D.Frame^+15)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    v19 := LongInt(Int64(v18) - (1));
    v20 := LongInt(Int64(v16) - (v19));
    v21 := D.Words[D.Check(D.Frame^+22)];
    v22 := LongInt(Int64(v20) + (v21));
    D.Words[D.Check(D.Frame^+10)] := v22;
    v23 := D.Words[D.Check(D.Frame^+17)];
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := D.Words[D.Check(D.Frame^+13)];
    v26 := LongInt(Int64(v24) * (v25));
    v27 := LongInt(Int64(v23) + (v26));
    D.Words[D.Check(D.Frame^+29)] := v27;
    v28 := D.Words[D.Check(D.Frame^-1)];
    v29 := LongInt(Int64(v28) + (1));
    v30 := D.Words[D.Check(D.Frame^+21)];
    v31 := LongInt(Int64(v29) - (v30));
    D.Words[D.Check(D.Frame^+11)] := v31;
    v32 := D.Words[D.Check(D.Frame^+17)];
    v33 := D.Words[D.Check(D.Frame^+11)];
    v34 := D.Words[D.Check(D.Frame^+13)];
    v35 := LongInt(Int64(v33) * (v34));
    v36 := LongInt(Int64(v32) + (v35));
    D.Words[D.Check(D.Frame^+32)] := v36;
    begin D.Step(4153); goto B4153 end;
  B4153:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+28)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    v7 := D.Words[D.Check(D.Frame^+28)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(D.Frame^+27)] := v8;
    D.Words[D.Check(D.Frame^+16)] := 0;
    v9 := D.Words[D.Check(D.Frame^+27)];
    D.Words[D.Check(D.Frame^+25)] := v9;
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(Int64(v10)+17)];
    v12 := D.Words[D.Check(D.Frame^+28)];
    if (v12<0) or (v12>255) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v11,v12)];
    D.Words[D.Check(D.Frame^+26)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(Int64(v14) + (258));
    v16 := D.Words[D.Check(D.Frame^+28)];
    if (v16<0) or (v16>255) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v15)+(v16))];
    D.Words[D.Check(D.Frame^+9)] := v17;
    v18 := D.Words[D.Check(D.Frame^+15)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    D.Words[D.Check(D.Frame^+24)] := v19;
    v20 := D.Words[D.Check(D.Frame^+12)];
    if v20=0 then begin D.Step(4250); goto B4250 end else begin D.Step(4207); goto B4207 end;
  B4207:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Words[D.Check(D.Frame^+28)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := D.Check(D.Frame^+29);
    v5 := D.Words[D.Check(D.Frame^+19)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Check(D.Frame^+32);
    v7 := D.Words[D.Check(D.Frame^+19)];
    Dec(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Check(D.Frame^+18)];
    v9 := D.Words[D.Check(D.Frame^+28)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v8,v9)];
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+24)] := v12;
    v13 := D.Check(D.Frame^-2);
    v14 := D.Words[D.Check(D.Frame^+19)];
    Dec(D.Words[D.Check(v13)],v14);
    v15 := D.Check(D.Frame^+17);
    v16 := D.Words[D.Check(D.Frame^+19)];
    Dec(D.Words[D.Check(v15)],v16);
    begin D.Step(4250); goto B4250 end;
  B4250:
    v1 := D.Words[D.Check(D.Frame^+24)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4259); goto B4259 end else begin D.Step(4255); goto B4255 end;
  B4255:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+24)] := v2;
    begin D.Step(4259); goto B4259 end;
  B4259:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(4305); goto B4305 end else begin D.Step(4267); goto B4267 end;
  B4267:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+19)] := v4;
    v5 := D.Check(D.Frame^-2);
    v6 := D.Words[D.Check(D.Frame^+19)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Check(D.Frame^+29);
    v8 := D.Words[D.Check(D.Frame^+19)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Check(D.Frame^+26);
    v10 := D.Words[D.Check(D.Frame^+19)];
    Dec(D.Words[D.Check(v9)],v10);
    v11 := D.Check(D.Frame^+24);
    v12 := D.Words[D.Check(D.Frame^+19)];
    Dec(D.Words[D.Check(v11)],v12);
    v13 := D.Check(D.Frame^+32);
    v14 := D.Words[D.Check(D.Frame^+19)];
    Inc(D.Words[D.Check(v13)],v14);
    v15 := D.Check(D.Frame^+17);
    v16 := D.Words[D.Check(D.Frame^+19)];
    Inc(D.Words[D.Check(v15)],v16);
    begin D.Step(4305); goto B4305 end;
  B4305:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(4323); goto B4323 end else begin D.Step(4311); goto B4311 end;
  B4311:
    v1 := D.Check(D.Frame^+25);
    v2 := D.Words[D.Check(D.Frame^+26)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+16);
    v4 := D.Words[D.Check(D.Frame^+26)];
    Dec(D.Words[D.Check(v3)],v4);
    begin D.Step(4394); goto B4394 end;
  B4323:
    v1 := D.Words[D.Check(D.Frame^+26)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4394); goto B4394 end else begin D.Step(4329); goto B4329 end;
  B4329:
    v1 := D.Words[D.Check(D.Frame^+26)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^-3)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := Ord(v4 > v9);
    if v10=0 then begin D.Step(4360); goto B4360 end else begin D.Step(4348); goto B4348 end;
  B4348:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+19)] := v7;
    begin D.Step(4360); goto B4360 end;
  B4360:
    v1 := D.Words[D.Check(D.Frame^+29)];
    v2 := D.Words[D.Check(D.Frame^+32)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4369;
    D.Enter(39,D.Frame^);
    Exit;
  B4369:
    v1 := D.Check(D.Frame^-2);
    v2 := D.Words[D.Check(D.Frame^+26)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+29);
    v4 := D.Words[D.Check(D.Frame^+26)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+24);
    v6 := D.Words[D.Check(D.Frame^+26)];
    Dec(D.Words[D.Check(v5)],v6);
    v7 := D.Check(D.Frame^+32);
    v8 := D.Words[D.Check(D.Frame^+26)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Check(D.Frame^+17);
    v10 := D.Words[D.Check(D.Frame^+26)];
    Inc(D.Words[D.Check(v9)],v10);
    begin D.Step(4394); goto B4394 end;
  B4394:
    v1 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4406); goto B4406 end else begin D.Step(4403); goto B4403 end;
  B4403:
    v1 := D.Words[D.Check(D.Frame^+25)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    begin D.Step(4406); goto B4406 end;
  B4406:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Check(D.Frame^+28)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Check(D.Frame^+20)] := v4;
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+15)];
    v9 := D.Words[D.Check(Int64(v8)+15)];
    v10 := D.Words[D.Check(D.Frame^+28)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v9,v10)];
    v12 := LongInt(Int64(v7) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+19)] := v13;
    v14 := D.Words[D.Check(D.Frame^-1)];
    v15 := D.Words[D.Check(D.Frame^+20)];
    v16 := LongInt(Int64(v14) - (v15));
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(D.Frame^+20)] := v17;
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := Ord(v17 >= v18);
    if v19=0 then begin D.Step(4511); goto B4511 end else begin D.Step(4449); goto B4449 end;
  B4449:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4511); goto B4511 end else begin D.Step(4455); goto B4455 end;
  B4455:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(4472); goto B4472 end else begin D.Step(4461); goto B4461 end;
  B4461:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+30)] := v5;
    begin D.Step(4488); goto B4488 end;
  B4472:
    v1 := D.Words[D.Check(D.Frame^+29)];
    D.Words[D.Check(D.Frame^+30)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+27)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.Check(D.Frame^+16)] := v8;
    begin D.Step(4488); goto B4488 end;
  B4488:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(4505); goto B4505 end else begin D.Step(4494); goto B4494 end;
  B4494:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+31)] := v5;
    begin D.Step(4519); goto B4519 end;
  B4505:
    v1 := D.Words[D.Check(D.Frame^+32)];
    D.Words[D.Check(D.Frame^+31)] := v1;
    begin D.Step(4519); goto B4519 end;
  B4511:
    v1 := D.Words[D.Check(D.Frame^+29)];
    D.Words[D.Check(D.Frame^+30)] := v1;
    v2 := D.Words[D.Check(D.Frame^+29)];
    D.Words[D.Check(D.Frame^+31)] := v2;
    begin D.Step(4519); goto B4519 end;
  B4519:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 > v8);
    if v9=0 then begin D.Step(4544); goto B4544 end else begin D.Step(4533); goto B4533 end;
  B4533:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+14)] := v7;
    begin D.Step(4544); goto B4544 end;
  B4544:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 > v8);
    if v9=0 then begin D.Step(4571); goto B4571 end else begin D.Step(4559); goto B4559 end;
  B4559:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+25)] := v7;
    begin D.Step(4571); goto B4571 end;
  B4571:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4608); goto B4608 end else begin D.Step(4577); goto B4577 end;
  B4577:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+29)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+30)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+31)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+32)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+25)];
    v7 := D.Words[D.Check(D.Frame^+27)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4604;
    D.Enter(38,D.Frame^);
    Exit;
  B4604:
    D.Release(4);
    begin D.Step(4637); goto B4637 end;
  B4608:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+29)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+30)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+31)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+32)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+25)];
    v7 := D.Words[D.Check(D.Frame^+27)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 4635;
    D.Enter(37,D.Frame^);
    Exit;
  B4635:
    D.Release(4);
    begin D.Step(4637); goto B4637 end;
  B4637:
    v1 := D.Check(D.Frame^-2);
    v2 := D.Words[D.Check(D.Frame^+24)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+17);
    v4 := D.Words[D.Check(D.Frame^+24)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+29);
    v6 := D.Words[D.Check(D.Frame^+24)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Check(D.Frame^+32);
    v8 := D.Words[D.Check(D.Frame^+24)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := Ord(v11=0);
    if v12<>0 then begin D.ResultWord(1); begin D.Step(4677); goto B4677 end end else begin D.Step(4667); goto B4667 end;
  B4667:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^-3)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 > v6);
    D.ResultWord(v7);
    begin D.Step(4677); goto B4677 end;
  B4677:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4153); goto B4153 end else begin D.Step(4680); goto B4680 end;
  B4680:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4683, B4694, B4703;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4683: goto B4683;
      4694: goto B4694;
      4703: goto B4703;
    else D.Trap('invalid continuation') end;
  B4683:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 4694;
    D.Invoke(D.Target(6),5);
    Exit;
  B4694:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(v3);
    PC := 4703;
    D.Invoke(D.Target(6),6);
    Exit;
  B4703:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    160..160: Routine29;
    166..166: Routine30;
    172..172: Routine31;
    179..179: Routine32;
    186..277: Routine2;
    278..328: Routine33;
    329..395: Routine1;
    396..692: Routine3;
    696..759: Routine34;
    763..1126: Routine4;
    1130..1162: Routine5;
    1163..1195: Routine6;
    1196..1251: Routine7;
    1256..1305: Routine8;
    1310..1341: Routine9;
    1348..1392: Routine10;
    1397..1441: Routine11;
    1446..1475: Routine12;
    1479..1508: Routine13;
    1512..1541: Routine14;
    1545..1574: Routine15;
    1578..1607: Routine16;
    1611..1640: Routine17;
    1644..1673: Routine18;
    1677..1706: Routine19;
    1712..1926: Routine20;
    1927..1960: Routine35;
    1962..2522: Routine21;
    2523..2555: Routine22;
    2566..2607: Routine23;
    2617..2658: Routine24;
    2668..2700: Routine25;
    2710..2752: Routine26;
    2761..2805: Routine27;
    2814..3169: Routine36;
    3171..3438: Routine37;
    3439..3745: Routine38;
    3746..3938: Routine39;
    3939..4680: Routine28;
    4683..4703: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
