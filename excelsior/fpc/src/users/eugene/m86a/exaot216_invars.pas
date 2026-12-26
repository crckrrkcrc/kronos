unit ExAot216_inVars;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inVars.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init216(var Image: TCodeModule);
procedure Run216(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init216(var Image: TCodeModule);
  const DataBytes: array[0..539] of Byte = (
    105,110,86,97,114,115,0,0,112,97,110,105,99,58,32,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,
    0,0,0,0,114,97,110,103,101,32,99,104,101,99,107,32,101,114,114,111,114,0,0,0,65,68,82,58,32,105,108,108,
    101,103,97,108,32,112,97,114,97,109,101,116,101,114,0,0,117,110,114,101,97,108,105,122,101,100,0,0,83,73,71,78,
    58,32,105,108,108,101,103,97,108,32,116,121,112,101,0,0,253,2,0,0,28,3,0,0,245,2,0,0,28,3,0,0,
    28,3,0,0,28,3,0,0,28,3,0,0,190,2,0,0,223,2,0,0,227,2,0,0,201,2,0,0,212,2,0,0,
    229,2,0,0,28,3,0,0,225,2,0,0,5,3,0,0,235,2,0,0,239,2,0,0,241,2,0,0,1,3,0,0,
    7,3,0,0,237,2,0,0,243,2,0,0,3,3,0,0,231,2,0,0,233,2,0,0,28,3,0,0,28,3,0,0,
    28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,21,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,
    28,3,0,0,28,3,0,0,25,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,
    28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,
    28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,
    28,3,0,0,13,3,0,0,9,3,0,0,28,3,0,0,28,3,0,0,28,3,0,0,17,3,0,0,249,2,0,0,
    88,3,0,0,92,3,0,0,90,3,0,0,94,3,0,0,110,3,0,0,116,3,0,0,118,3,0,0,120,3,0,0,
    148,3,0,0,148,3,0,0,148,3,0,0,148,3,0,0,148,3,0,0,122,3,0,0,129,3,0,0,136,3,0,0,
    148,3,0,0,143,3,0,0,145,3,0,0,181,3,0,0,114,0,0,0,198,1,0,0,127,1,0,0,58,1,0,0,
    234,0,0,0,164,0,0,0,150,3,0,0,21,2,0,0,71,2,0,0,59,2,0,0,40,2,0,0,132,2,0,0,
    143,2,0,0,154,2,0,0,68,3,0,0,72,0,0,0,43,3,0,0,2,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inVars'; Path := Name+'.pas';
    Pool := 115; Procs := 18; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 33; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 234;
    Imports[2].Target := 231;
    Imports[3].Target := 226;
    Imports[4].Target := 227;
    Imports[5].Target := 233;
  end end;

procedure Run216(var PC: Integer; const D: TDirectContext);
  procedure Routine16;
  label B72, B82, B88, B94, B98, B111;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      72: goto B72;
      82: goto B82;
      88: goto B88;
      94: goto B94;
      98: goto B98;
      111: goto B111;
    else D.Trap('invalid continuation') end;
  B72:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(98); goto B98 end else begin D.Step(82); goto B82 end;
  B82:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(98); goto B98 end else begin D.Step(88); goto B88 end;
  B88:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(98); goto B98 end else begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(25)] := v2;
    begin D.Step(98); goto B98 end;
  B98:
    v1 := D.Words[D.Global(25)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(2),10);
    D.Store(v6);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 111;
    D.IndirectCall();
    Exit;
  B111:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B114, B122, B135;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      114: goto B114;
      122: goto B122;
      135: goto B135;
    else D.Trap('invalid continuation') end;
  B114:
    D.Reserve(1);
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(135); goto B135 end else begin D.Step(122); goto B122 end;
  B122:
    v1 := D.Global(9);
    v2 := D.Global(10);
    v3 := D.Words[D.Global(21)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 135;
    D.Invoke(D.Target(3),10);
    Exit;
  B135:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Global(10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(Int64(v5)+0)] := 5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+3)] := 0;
    v9 := D.Global(21);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Global(21)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v11);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B164, B173, B186;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      164: goto B164;
      173: goto B173;
      186: goto B186;
    else D.Trap('invalid continuation') end;
  B164:
    D.Reserve(1);
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(20)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(186); goto B186 end else begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Global(19);
    v2 := D.Global(20);
    v3 := D.Words[D.Global(24)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(40);
    PC := 186;
    D.Invoke(D.Target(3),10);
    Exit;
  B186:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(24)];
    v3 := D.Words[D.Global(20)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*10);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 5;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+4)] := 5;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+6)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+7)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+8)] := 1;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+9)] := 4;
    v14 := D.Global(24);
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Global(24)];
    v16 := LongInt(Int64(v15) - (1));
    D.ResultWord(v16);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B234, B246, B259, B272, B306;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      234: goto B234;
      246: goto B246;
      259: goto B259;
      272: goto B272;
      306: goto B306;
    else D.Trap('invalid continuation') end;
  B234:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(259); goto B259 end else begin D.Step(246); goto B246 end;
  B246:
    v1 := D.Global(3);
    v2 := D.Global(4);
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(12);
    PC := 259;
    D.Invoke(D.Target(3),10);
    Exit;
  B259:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(306); goto B306 end else begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(3)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*3);
    D.Words[D.Check(Int64(v8)+1)] := 0;
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Global(4)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Check(Int64(v9)+Int64(v10)*3);
    v13 := -(1);
    D.Words[D.Check(Int64(v12)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(272); goto B272 end else begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B314, B322, B325, B334, B347, B360, B375;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      314: goto B314;
      322: goto B322;
      325: goto B325;
      334: goto B334;
      347: goto B347;
      360: goto B360;
      375: goto B375;
    else D.Trap('invalid continuation') end;
  B314:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(325); goto B325 end else begin D.Step(322); goto B322 end;
  B322:
    D.Trap('TRAP 72');
    Exit;
  B325:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(7)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(347); goto B347 end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Global(6);
    v2 := D.Global(7);
    v3 := D.Words[D.Global(8)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 347;
    D.Invoke(D.Target(3),10);
    Exit;
  B347:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(375); goto B375 end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(360); goto B360 end else begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B383, B392, B404, B416;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      383: goto B383;
      392: goto B392;
      404: goto B404;
      416: goto B416;
    else D.Trap('invalid continuation') end;
  B383:
    D.Reserve(1);
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(416); goto B416 end else begin D.Step(392); goto B392 end;
  B392:
    v1 := D.Global(15);
    v2 := D.Global(16);
    v3 := D.Words[D.Global(23)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 404;
    D.Invoke(D.Target(3),10);
    Exit;
  B404:
    v1 := D.Global(17);
    v2 := D.Global(18);
    v3 := D.Words[D.Global(16)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 416;
    D.Invoke(D.Target(3),10);
    Exit;
  B416:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(16)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := -(1);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+2)] := 0;
    v9 := D.Words[D.Global(17)];
    v10 := D.Words[D.Global(23)];
    v11 := D.Words[D.Global(18)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := -(1);
    D.Words[D.Check(Int64(v9)+(v10))] := v12;
    v13 := D.Global(23);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Global(23)];
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B454, B462, B475, B487;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      454: goto B454;
      462: goto B462;
      475: goto B475;
      487: goto B487;
    else D.Trap('invalid continuation') end;
  B454:
    D.Reserve(1);
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(487); goto B487 end else begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Global(11);
    v2 := D.Global(12);
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(28);
    PC := 475;
    D.Invoke(D.Target(3),10);
    Exit;
  B475:
    v1 := D.Global(13);
    v2 := D.Global(14);
    v3 := D.Words[D.Global(22)];
    v4 := LongInt(Int64(v3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 487;
    D.Invoke(D.Target(3),10);
    Exit;
  B487:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(22)];
    v3 := D.Words[D.Global(14)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Global(11)];
    v6 := D.Words[D.Global(22)];
    v7 := D.Words[D.Global(12)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*7);
    D.Words[D.Check(D.Frame^+4)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := -(1);
    D.Words[D.Check(Int64(v9)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+2)] := 0;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+3)] := 0;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v13)+4)] := 0;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+5)] := 0;
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v15)+6)] := 0;
    v16 := D.Global(22);
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Global(22)];
    v18 := LongInt(Int64(v17) - (1));
    D.ResultWord(v18);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B533, B539, B546, B551;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      533: goto B533;
      539: goto B539;
      546: goto B546;
      551: goto B551;
    else D.Trap('invalid continuation') end;
  B533:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(551); goto B551 end end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 17);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(551); goto B551 end end else begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 22);
    D.ResultWord(v3);
    begin D.Step(551); goto B551 end;
  B551:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B552, B558, B565, B570;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      552: goto B552;
      558: goto B558;
      565: goto B565;
      570: goto B570;
    else D.Trap('invalid continuation') end;
  B552:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(570); goto B570 end end else begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 19);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(570); goto B570 end end else begin D.Step(565); goto B565 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 23);
    D.ResultWord(v3);
    begin D.Step(570); goto B570 end;
  B570:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B571, B577, B582;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      571: goto B571;
      577: goto B577;
      582: goto B582;
    else D.Trap('invalid continuation') end;
  B571:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(582); goto B582 end end else begin D.Step(577); goto B577 end;
  B577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 25);
    D.ResultWord(v3);
    begin D.Step(582); goto B582 end;
  B582:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B583, B593, B595, B602, B609, B616, B618, B621, B626, B628, B634, B639;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      583: goto B583;
      593: goto B593;
      595: goto B595;
      602: goto B602;
      609: goto B609;
      616: goto B616;
      618: goto B618;
      621: goto B621;
      626: goto B626;
      628: goto B628;
      634: goto B634;
      639: goto B639;
    else D.Trap('invalid continuation') end;
  B583:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(595); goto B595 end else begin D.Step(593); goto B593 end;
  B593:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 21);
    if v3=0 then begin D.Step(618); goto B618 end else begin D.Step(602); goto B602 end;
  B602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 22);
    if v3=0 then begin D.Step(618); goto B618 end else begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 23);
    if v3=0 then begin D.Step(618); goto B618 end else begin D.Step(616); goto B616 end;
  B616:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(628); goto B628 end else begin D.Step(626); goto B626 end;
  B626:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B628:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(639); goto B639 end else begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(621); goto B621 end;
  B639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 10);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B644, B650, B654;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      644: goto B644;
      650: goto B650;
      654: goto B654;
    else D.Trap('invalid continuation') end;
  B644:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(654); goto B654 end end else begin D.Step(650); goto B650 end;
  B650:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(654); goto B654 end;
  B654:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B655, B661, B665;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      655: goto B655;
      661: goto B661;
      665: goto B665;
    else D.Trap('invalid continuation') end;
  B655:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(665); goto B665 end end else begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 15);
    D.ResultWord(v3);
    begin D.Step(665); goto B665 end;
  B665:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B666, B678, B689, B699, B702, B713, B724, B735, B737, B739, B741, B743, B745, B747, B749, B751, B753, B755, B757, B760, B761, B764, B765, B768, B769, B771, B773, B775, B777, B780, B781, B784, B785, B788, B789, B792, B793, B795, B796, B807, B810;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      666: goto B666;
      678: goto B678;
      689: goto B689;
      699: goto B699;
      702: goto B702;
      713: goto B713;
      724: goto B724;
      735: goto B735;
      737: goto B737;
      739: goto B739;
      741: goto B741;
      743: goto B743;
      745: goto B745;
      747: goto B747;
      749: goto B749;
      751: goto B751;
      753: goto B753;
      755: goto B755;
      757: goto B757;
      760: goto B760;
      761: goto B761;
      764: goto B764;
      765: goto B765;
      768: goto B768;
      769: goto B769;
      771: goto B771;
      773: goto B773;
      775: goto B775;
      777: goto B777;
      780: goto B780;
      781: goto B781;
      784: goto B784;
      785: goto B785;
      788: goto B788;
      789: goto B789;
      792: goto B792;
      793: goto B793;
      795: goto B795;
      796: goto B796;
      807: goto B807;
      810: goto B810;
    else D.Trap('invalid continuation') end;
  B666:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+28;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(689); goto B689 end else begin D.Step(678); goto B678 end;
  B678:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 689;
    D.Enter(16,D.Frame^);
    Exit;
  B689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=67));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(795); goto B795 end else begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B702:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(20)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B713:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(20)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B724:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(20)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B735:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B737:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B739:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B741:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B743:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B745:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B747:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B749:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B751:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B753:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B755:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 760;
    D.Enter(14,D.Frame^);
    Exit;
  B760:
    D.ReturnFrame();
    Exit;
  B761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 764;
    D.Enter(14,D.Frame^);
    Exit;
  B764:
    D.ReturnFrame();
    Exit;
  B765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 768;
    D.Enter(14,D.Frame^);
    Exit;
  B768:
    D.ReturnFrame();
    Exit;
  B769:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B771:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B773:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B775:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B777:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 780;
    D.Enter(14,D.Frame^);
    Exit;
  B780:
    D.ReturnFrame();
    Exit;
  B781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 784;
    D.Enter(14,D.Frame^);
    Exit;
  B784:
    D.ReturnFrame();
    Exit;
  B785:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 788;
    D.Enter(14,D.Frame^);
    Exit;
  B788:
    D.ReturnFrame();
    Exit;
  B789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 792;
    D.Enter(14,D.Frame^);
    Exit;
  B792:
    D.ReturnFrame();
    Exit;
  B793:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B795:
    v1 := D.Argument();
    begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+23;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 807;
    D.Enter(16,D.Frame^);
    Exit;
  B807:
    D.Trap('TRAP 70');
    Exit;
  B810:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B811, B818, B820, B826, B831, B834;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      811: goto B811;
      818: goto B818;
      820: goto B820;
      826: goto B826;
      831: goto B831;
      834: goto B834;
    else D.Trap('invalid continuation') end;
  B811:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(820); goto B820 end else begin D.Step(818); goto B818 end;
  B818:
    D.ResultWord(5);
    D.ReturnFrame();
    Exit;
  B820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 12);
    if v3=0 then begin D.Step(834); goto B834 end else begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 831;
    D.Enter(17,v3);
    Exit;
  B831:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B834:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B836, B853, B856, B858, B860, B862, B874, B876, B878, B881, B884, B886, B888, B890, B894, B897, B901, B904, B908, B911, B913, B915, B916;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      836: goto B836;
      853: goto B853;
      856: goto B856;
      858: goto B858;
      860: goto B860;
      862: goto B862;
      874: goto B874;
      876: goto B876;
      878: goto B878;
      881: goto B881;
      884: goto B884;
      886: goto B886;
      888: goto B888;
      890: goto B890;
      894: goto B894;
      897: goto B897;
      901: goto B901;
      904: goto B904;
      908: goto B908;
      911: goto B911;
      913: goto B913;
      915: goto B915;
      916: goto B916;
    else D.Trap('invalid continuation') end;
  B836:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+96;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (8));
    v6 := Ord((v5>=0) and (v5<=18));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(915); goto B915 end else begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B856:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B858:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B860:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B862:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(20)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := D.Words[D.Check(Int64(v5)+8)];
    if v6=0 then begin D.Step(876); goto B876 end else begin D.Step(874); goto B874 end;
  B874:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B876:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B878:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 881;
    D.Enter(15,D.Frame^);
    Exit;
  B881:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B884:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B886:
    D.ResultWord(4);
    D.ReturnFrame();
    Exit;
  B888:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 894;
    D.Enter(17,D.Frame^);
    Exit;
  B894:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B897:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 901;
    D.Enter(17,D.Frame^);
    Exit;
  B901:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 908;
    D.Enter(17,D.Frame^);
    Exit;
  B908:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B911:
    D.ResultWord(7);
    D.ReturnFrame();
    Exit;
  B913:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B915:
    v1 := D.Argument();
    begin D.Step(916); goto B916 end;
  B916:
    D.ResultWord(6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B918, B935, B937, B947;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      918: goto B918;
      935: goto B935;
      937: goto B937;
      947: goto B947;
    else D.Trap('invalid continuation') end;
  B918:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(16)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(947); goto B947 end else begin D.Step(935); goto B935 end;
  B935:
    D.ResultWord(2);
    PC := 937;
    D.Enter(4,D.Frame^);
    Exit;
  B937:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(16)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    begin D.Step(947); goto B947 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B949;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      949: goto B949;
    else D.Trap('invalid continuation') end;
  B949:
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(6)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(9)] := 2147483520;
    v3 := -(1);
    D.Words[D.Global(10)] := v3;
    D.Words[D.Global(11)] := 2147483520;
    v4 := -(1);
    D.Words[D.Global(12)] := v4;
    D.Words[D.Global(13)] := 2147483520;
    v5 := -(1);
    D.Words[D.Global(14)] := v5;
    D.Words[D.Global(15)] := 2147483520;
    v6 := -(1);
    D.Words[D.Global(16)] := v6;
    D.Words[D.Global(17)] := 2147483520;
    v7 := -(1);
    D.Words[D.Global(18)] := v7;
    D.Words[D.Global(19)] := 2147483520;
    v8 := -(1);
    D.Words[D.Global(20)] := v8;
    D.Words[D.Global(25)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    72..111: Routine16;
    114..135: Routine1;
    164..186: Routine6;
    234..306: Routine5;
    314..375: Routine4;
    383..416: Routine3;
    454..487: Routine2;
    533..551: Routine8;
    552..570: Routine11;
    571..582: Routine10;
    583..639: Routine9;
    644..654: Routine12;
    655..665: Routine13;
    666..810: Routine14;
    811..834: Routine17;
    836..916: Routine15;
    918..947: Routine7;
    949..949: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
