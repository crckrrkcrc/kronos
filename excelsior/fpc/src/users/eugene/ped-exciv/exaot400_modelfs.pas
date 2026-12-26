unit ExAot400_ModelFS;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/ModelFS.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init400(var Image: TCodeModule);
procedure Run400(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init400(var Image: TCodeModule);
  const DataBytes: array[0..131] of Byte = (
    77,111,100,101,108,70,83,0,73,79,32,101,114,114,111,114,44,32,102,105,108,101,32,34,37,115,34,44,32,37,115,46,
    0,0,0,0,37,115,46,109,100,108,0,0,114,0,0,0,37,115,46,109,100,108,0,0,114,119,0,0,114,119,0,0,
    145,3,0,0,142,0,0,0,243,0,0,0,137,1,0,0,61,2,0,0,56,3,0,0,60,3,0,0,62,3,0,0,
    44,0,0,0,62,0,0,0,83,0,0,0,6,0,0,0,100,0,0,0,4,0,0,0,21,0,0,0,3,0,0,0,
    21,0,0,0);

  begin with Image do begin
    Name := 'ModelFS'; Path := Name+'.pas';
    Pool := 16; Procs := 11; Code := Procs;
    Multi := 3; Extra := 142;
    Globals := 20; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 408;
    Imports[1].Target := 0;
    Imports[2].Target := 403;
    Imports[3].Target := 55;
    Imports[4].Target := 36;
    Imports[5].Target := 38;
    Imports[6].Target := 34;
  end end;

procedure Run400(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B44;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      44: goto B44;
    else D.Trap('invalid continuation') end;
  B44:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 and (31);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := SarLongInt(v7,5 and 31);
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v6)+(v8))];
    v11 := Ord((Cardinal(v5)<32) and Odd(Cardinal(v10) shr (v5 and 31)));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B62;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      62: goto B62;
    else D.Trap('invalid continuation') end;
  B62:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,5 and 31);
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Int64(v4) + (v6));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := v9 and (31);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v8);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] or (1 shl v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B83, B90, B91, B122, B129, B137, B141;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      83: goto B83;
      90: goto B90;
      91: goto B91;
      122: goto B122;
      129: goto B129;
      137: goto B137;
      141: goto B141;
    else D.Trap('invalid continuation') end;
  B83:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(91); goto B91 end else begin D.Step(90); goto B90 end;
  B90:
    D.ReturnFrame();
    Exit;
  B91:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 80;
    v4 := D.ExternalWord(D.Target(3),9);
    v5 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(24);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 122;
    D.Invoke(D.Target(2),6);
    Exit;
  B122:
    D.Release(3);
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(137); goto B137 end else begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(4100);
    PC := 137;
    D.Invoke(D.Target(7),5);
    Exit;
  B137:
    D.ResultWord(4);
    PC := 141;
    D.Invoke(D.Target(5),4);
    Exit;
  B141:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B142, B175, B189, B190, B197, B205, B209, B233, B237;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      142: goto B142;
      175: goto B175;
      189: goto B189;
      190: goto B190;
      197: goto B197;
      205: goto B205;
      209: goto B209;
      233: goto B233;
      237: goto B237;
    else D.Trap('invalid continuation') end;
  B142:
    D.Reserve(4);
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
    v7 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Reserve(2);
    v9 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    D.Words[D.Check(Int64(v8)+0)] := 80;
    v10 := D.Pool()+9;
    D.ResultWord(v10);
    D.ResultWord(6);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 175;
    D.Invoke(D.Target(1),4);
    Exit;
  B175:
    D.Release(3);
    v1 := D.Global(5);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(80);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 189;
    D.Invoke(D.Target(3),1);
    Exit;
  B189:
    PC := 190;
    D.Enter(10,D.Frame^);
    Exit;
  B190:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(205); goto B205 end else begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(4100);
    PC := 205;
    D.Invoke(D.Target(7),4);
    Exit;
  B205:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := LongInt(Int64(v3) + (1024));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(209); goto B209 end else begin D.Step(233); goto B233 end;
  B233:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 237;
    D.Invoke(D.Target(3),18);
    Exit;
  B237:
    v1 := D.Argument();
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Global(2)] := v2;
    D.Words[D.Global(8)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B243, B276, B294, B299, B304, B305, B307, B321, B324, B329, B337, B341, B365, B376, B392;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      243: goto B243;
      276: goto B276;
      294: goto B294;
      299: goto B299;
      304: goto B304;
      305: goto B305;
      307: goto B307;
      321: goto B321;
      324: goto B324;
      329: goto B329;
      337: goto B337;
      341: goto B341;
      365: goto B365;
      376: goto B376;
      392: goto B392;
    else D.Trap('invalid continuation') end;
  B243:
    D.Reserve(4);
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
    v7 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Reserve(2);
    v9 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    D.Words[D.Check(Int64(v8)+0)] := 80;
    v10 := D.Pool()+12;
    D.ResultWord(v10);
    D.ResultWord(6);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 276;
    D.Invoke(D.Target(1),4);
    Exit;
  B276:
    D.Release(3);
    D.Words[D.Check(D.Frame^+6)] := 50000;
    v1 := D.Global(5);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+14;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(80);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 294;
    D.Invoke(D.Target(3),1);
    Exit;
  B294:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(307); goto B307 end else begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 304;
    D.Invoke(D.Target(3),20);
    Exit;
  B304:
    PC := 305;
    D.Enter(10,D.Frame^);
    Exit;
  B305:
    begin D.Step(324); goto B324 end;
  B307:
    v1 := D.Global(5);
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Pool()+15;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(80);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v4);
    PC := 321;
    D.Invoke(D.Target(3),2);
    Exit;
  B321:
    D.Release(1);
    PC := 324;
    D.Enter(10,D.Frame^);
    Exit;
  B324:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(337); goto B337 end else begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(4100);
    PC := 337;
    D.Invoke(D.Target(7),4);
    Exit;
  B337:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := LongInt(Int64(v3) + (1024));
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(341); goto B341 end else begin D.Step(365); goto B365 end;
  B365:
    D.Words[D.Global(7)] := 1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 99;
    begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(376); goto B376 end else begin D.Step(392); goto B392 end;
  B392:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B393, B397, B403, B408, B424, B429, B434, B466, B467, B471, B481, B485, B498, B499, B514, B551;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      393: goto B393;
      397: goto B397;
      403: goto B403;
      408: goto B408;
      424: goto B424;
      429: goto B429;
      434: goto B434;
      466: goto B466;
      467: goto B467;
      471: goto B471;
      481: goto B481;
      485: goto B485;
      498: goto B498;
      499: goto B499;
      514: goto B514;
      551: goto B551;
    else D.Trap('invalid continuation') end;
  B393:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Words[D.Global(8)];
    v2 := SarLongInt(v1,10 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 3);
    if v2=0 then begin D.Step(429); goto B429 end else begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(Int64(v3)+(1024))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(429); goto B429 end else begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(403); goto B403 end;
  B429:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(499); goto B499 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (3);
    D.Words[D.Global(11)] := v3;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*1025);
    v7 := LongInt(Int64(v6) + (1024));
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Cardinal(v9) shl (12 and 31));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Global(5)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(0);
    PC := 466;
    D.Invoke(D.Target(3),16);
    Exit;
  B466:
    PC := 467;
    D.Enter(10,D.Frame^);
    Exit;
  B467:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 471;
    D.Invoke(D.Target(3),18);
    Exit;
  B471:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 > 4096);
    if v4=0 then begin D.Step(485); goto B485 end else begin D.Step(481); goto B481 end;
  B481:
    D.Words[D.Check(D.Frame^+6)] := 4096;
    begin D.Step(485); goto B485 end;
  B485:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 498;
    D.Invoke(D.Target(3),30);
    Exit;
  B498:
    PC := 499;
    D.Enter(10,D.Frame^);
    Exit;
  B499:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (1023);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 > 1024);
    if v5=0 then begin D.Step(551); goto B551 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(1024) - (v1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*1025);
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>1023) then D.Trap('range');
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v3,v8,v9);
    v10 := D.Global(8);
    v11 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v10)],v11);
    v12 := D.Check(D.Frame^+5);
    v13 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v12)],v13);
    v14 := D.Check(D.Frame^+4);
    v15 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v14)],v15);
    begin D.Step(397); goto B397 end;
  B551:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>1023) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v6,v7);
    v8 := D.Global(8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v8)],v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B573, B581, B584, B590, B595, B611, B616, B621, B645, B664, B665, B680, B681, B697, B716, B718, B726, B727, B742, B743, B758, B795, B821, B823;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      573: goto B573;
      581: goto B581;
      584: goto B584;
      590: goto B590;
      595: goto B595;
      611: goto B611;
      616: goto B616;
      621: goto B621;
      645: goto B645;
      664: goto B664;
      665: goto B665;
      680: goto B680;
      681: goto B681;
      697: goto B697;
      716: goto B716;
      718: goto B718;
      726: goto B726;
      727: goto B727;
      742: goto B742;
      743: goto B743;
      758: goto B758;
      795: goto B795;
      821: goto B821;
      823: goto B823;
    else D.Trap('invalid continuation') end;
  B573:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(584); goto B584 end else begin D.Step(581); goto B581 end;
  B581:
    D.Trap('TRAP 72');
    Exit;
  B584:
    v1 := D.Words[D.Global(8)];
    v2 := SarLongInt(v1,10 and 31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(590); goto B590 end;
  B590:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 3);
    if v2=0 then begin D.Step(616); goto B616 end else begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(Int64(v3)+(1024))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(616); goto B616 end else begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(590); goto B590 end;
  B616:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(743); goto B743 end else begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (3);
    D.Words[D.Global(11)] := v3;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*1025);
    v7 := D.Words[D.Check(Int64(v6)+(1024))];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(697); goto B697 end else begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(Int64(v4)+(1024))];
    v6 := LongInt(Cardinal(v5) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 664;
    D.Invoke(D.Target(3),16);
    Exit;
  B664:
    PC := 665;
    D.Enter(10,D.Frame^);
    Exit;
  B665:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 680;
    D.Invoke(D.Target(3),31);
    Exit;
  B680:
    PC := 681;
    D.Enter(10,D.Frame^);
    Exit;
  B681:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(Int64(v4)+(1024))];
    D.ResultWord(v1);
    D.ResultWord(99);
    D.ResultWord(v5);
    PC := 697;
    D.Enter(9,D.Frame^);
    Exit;
  B697:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := LongInt(Int64(v3) + (1024));
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(99);
    D.ResultWord(v7);
    PC := 716;
    D.Enter(8,D.Frame^);
    Exit;
  B716:
    v1 := D.Argument();
    if v1=0 then begin D.Step(743); goto B743 end else begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 726;
    D.Invoke(D.Target(3),16);
    Exit;
  B726:
    PC := 727;
    D.Enter(10,D.Frame^);
    Exit;
  B727:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 742;
    D.Invoke(D.Target(3),30);
    Exit;
  B742:
    PC := 743;
    D.Enter(10,D.Frame^);
    Exit;
  B743:
    v1 := D.Words[D.Global(8)];
    v2 := v1 and (1023);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 > 1024);
    if v5=0 then begin D.Step(795); goto B795 end else begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(1024) - (v1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*1025);
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>1023) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v7,v8,v9);
    v10 := D.Global(8);
    v11 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v10)],v11);
    v12 := D.Check(D.Frame^+5);
    v13 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v12)],v13);
    v14 := D.Check(D.Frame^+4);
    v15 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v14)],v15);
    begin D.Step(584); goto B584 end;
  B795:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v5,v6,v7);
    v8 := D.Global(8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Global(2)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(823); goto B823 end else begin D.Step(821); goto B821 end;
  B821:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(2)] := v1;
    begin D.Step(823); goto B823 end;
  B823:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B824;
  var v1, v2: LongInt;
  begin
    case PC of
      824: goto B824;
    else D.Trap('invalid continuation') end;
  B824:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B828;
  var v1: LongInt;
  begin
    case PC of
      828: goto B828;
    else D.Trap('invalid continuation') end;
  B828:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B830, B837, B838, B841, B845, B861, B880, B881, B896, B897, B906, B911, B912;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      830: goto B830;
      837: goto B837;
      838: goto B838;
      841: goto B841;
      845: goto B845;
      861: goto B861;
      880: goto B880;
      881: goto B881;
      896: goto B896;
      897: goto B897;
      906: goto B906;
      911: goto B911;
      912: goto B912;
    else D.Trap('invalid continuation') end;
  B830:
    D.Reserve(2);
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(838); goto B838 end else begin D.Step(837); goto B837 end;
  B837:
    D.ReturnFrame();
    Exit;
  B838:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(906); goto B906 end else begin D.Step(841); goto B841 end;
  B841:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*1025);
    v4 := D.Words[D.Check(Int64(v3)+(1024))];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(897); goto B897 end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    v5 := D.Words[D.Check(Int64(v4)+(1024))];
    v6 := LongInt(Cardinal(v5) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 880;
    D.Invoke(D.Target(3),16);
    Exit;
  B880:
    PC := 881;
    D.Enter(10,D.Frame^);
    Exit;
  B881:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*1025);
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(4096);
    PC := 896;
    D.Invoke(D.Target(3),31);
    Exit;
  B896:
    PC := 897;
    D.Enter(10,D.Frame^);
    Exit;
  B897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(845); goto B845 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 911;
    D.Invoke(D.Target(3),3);
    Exit;
  B911:
    PC := 912;
    D.Enter(10,D.Frame^);
    Exit;
  B912:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B913, B929;
  var v1: LongInt;
  begin
    case PC of
      913: goto B913;
      929: goto B929;
    else D.Trap('invalid continuation') end;
  B913:
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(10)] := 2147483520;
    v1 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(4100);
    PC := 929;
    D.Invoke(D.Target(7),4);
    Exit;
  B929:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..44: Routine8;
    62..62: Routine9;
    83..141: Routine10;
    142..237: Routine1;
    243..392: Routine2;
    393..551: Routine3;
    573..823: Routine4;
    824..824: Routine5;
    828..828: Routine6;
    830..912: Routine7;
    913..929: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
