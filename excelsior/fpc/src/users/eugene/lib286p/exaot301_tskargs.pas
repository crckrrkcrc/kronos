unit ExAot301_tskArgs;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib286p/tskArgs.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init301(var Image: TCodeModule);
procedure Run301(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init301(var Image: TCodeModule);
  const DataBytes: array[0..75] of Byte = (
    116,115,107,65,114,103,115,0,45,43,0,0,34,34,39,39,0,0,0,0,46,8,0,0,222,5,0,0,45,6,0,0,
    14,7,0,0,58,7,0,0,114,7,0,0,148,7,0,0,152,1,0,0,56,0,0,0,129,0,0,0,222,0,0,0,
    255,0,0,0,11,1,0,0,253,7,0,0);

  begin with Image do begin
    Name := 'tskArgs'; Path := Name+'.pas';
    Pool := 5; Procs := 14; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 11; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 842;
    Imports[1].Target := 37;
    Imports[2].Target := 34;
  end end;

procedure Run301(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B56, B63, B69, B76, B83, B89, B90, B95, B99, B117;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      56: goto B56;
      63: goto B63;
      69: goto B69;
      76: goto B76;
      83: goto B83;
      89: goto B89;
      90: goto B90;
      95: goto B95;
      99: goto B99;
      117: goto B117;
    else D.Trap('invalid continuation') end;
  B56:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    begin D.Step(63); goto B63 end;
  B63:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(83); goto B83 end else begin D.Step(69); goto B69 end;
  B69:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(83); goto B83 end else begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(63); goto B63 end;
  B83:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(90); goto B90 end else begin D.Step(89); goto B89 end;
  B89:
    D.ReturnFrame();
    Exit;
  B90:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 95;
    D.Invoke(D.Target(2),1);
    Exit;
  B95:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(99); goto B99 end;
  B99:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>7) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+(v4))] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(99); goto B99 end else begin D.Step(117); goto B117 end;
  B117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Global(5)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B129, B146, B159, B170, B188, B202, B205, B207, B213, B218;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      129: goto B129;
      146: goto B146;
      159: goto B159;
      170: goto B170;
      188: goto B188;
      202: goto B202;
      205: goto B205;
      207: goto B207;
      213: goto B213;
      218: goto B218;
    else D.Trap('invalid continuation') end;
  B129:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v5);
    D.ResultWord(5);
    PC := 146;
    D.Invoke(D.Target(2),1);
    Exit;
  B146:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 159;
    D.Invoke(D.Target(2),3);
    Exit;
  B159:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(188); goto B188 end else begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v4,v2)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(170); goto B170 end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v4)+4)] := 2147483520;
    v5 := D.Words[D.Global(4)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(205); goto B205 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B205:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(218); goto B218 end else begin D.Step(213); goto B213 end;
  B213:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(207); goto B207 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B222, B234, B246;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      222: goto B222;
      234: goto B234;
      246: goto B246;
    else D.Trap('invalid continuation') end;
  B222:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(246); goto B246 end else begin D.Step(234); goto B234 end;
  B234:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Check(Int64(v4)+17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 246;
    D.Invoke(D.Target(2),3);
    Exit;
  B246:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v7)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B255, B266;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      255: goto B255;
      266: goto B266;
    else D.Trap('invalid continuation') end;
  B255:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (14));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Check(Int64(v5)+20);
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 266;
    D.Enter(10,v7);
    Exit;
  B266:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B267, B277, B288, B295, B306, B340, B341, B351, B353, B368, B380, B385, B407;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      267: goto B267;
      277: goto B277;
      288: goto B288;
      295: goto B295;
      306: goto B306;
      340: goto B340;
      341: goto B341;
      351: goto B351;
      353: goto B353;
      368: goto B368;
      380: goto B380;
      385: goto B385;
      407: goto B407;
    else D.Trap('invalid continuation') end;
  B267:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(341); goto B341 end else begin D.Step(277); goto B277 end;
  B277:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (14));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (15));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 288;
    D.Invoke(D.Target(2),3);
    Exit;
  B288:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(306); goto B306 end else begin D.Step(295); goto B295 end;
  B295:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (9));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 306;
    D.Invoke(D.Target(2),3);
    Exit;
  B306:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (14));
    D.ForwardWords(v6,v8,2);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Check(Int64(v9)+16);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) + (14));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) + (15));
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(16);
    D.ResultWord(1);
    PC := 340;
    D.Invoke(D.Target(2),3);
    Exit;
  B340:
    D.ReturnFrame();
    Exit;
  B341:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(353); goto B353 end else begin D.Step(351); goto B351 end;
  B351:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (13));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 368;
    D.Invoke(D.Target(2),3);
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(32);
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(407); goto B407 end else begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    if (v8<0) or (v8>v10) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v11);
    v12 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v13)],1);
    begin D.Step(380); goto B380 end;
  B407:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B408, B433, B436, B442, B446, B463, B467, B480, B482, B493, B499, B518, B529, B540, B565, B577, B583, B590, B599, B603, B619, B626, B639, B644, B660, B665, B668, B675, B685, B698, B711, B718, B736, B741, B743, B746, B781, B791, B798, B820, B827, B841, B843, B846, B859, B869, B880, B893, B897, B908, B911, B924, B931, B949, B956, B961, B963, B968, B975, B984, B986, B992, B1002, B1007, B1010, B1024, B1038, B1051, B1062, B1073, B1075, B1081, B1091, B1097, B1104, B1107, B1120, B1127, B1139, B1154, B1160, B1171, B1177, B1183, B1194, B1197, B1203, B1216, B1222, B1233, B1239, B1245, B1256, B1264, B1274, B1279;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      408: goto B408;
      433: goto B433;
      436: goto B436;
      442: goto B442;
      446: goto B446;
      463: goto B463;
      467: goto B467;
      480: goto B480;
      482: goto B482;
      493: goto B493;
      499: goto B499;
      518: goto B518;
      529: goto B529;
      540: goto B540;
      565: goto B565;
      577: goto B577;
      583: goto B583;
      590: goto B590;
      599: goto B599;
      603: goto B603;
      619: goto B619;
      626: goto B626;
      639: goto B639;
      644: goto B644;
      660: goto B660;
      665: goto B665;
      668: goto B668;
      675: goto B675;
      685: goto B685;
      698: goto B698;
      711: goto B711;
      718: goto B718;
      736: goto B736;
      741: goto B741;
      743: goto B743;
      746: goto B746;
      781: goto B781;
      791: goto B791;
      798: goto B798;
      820: goto B820;
      827: goto B827;
      841: goto B841;
      843: goto B843;
      846: goto B846;
      859: goto B859;
      869: goto B869;
      880: goto B880;
      893: goto B893;
      897: goto B897;
      908: goto B908;
      911: goto B911;
      924: goto B924;
      931: goto B931;
      949: goto B949;
      956: goto B956;
      961: goto B961;
      963: goto B963;
      968: goto B968;
      975: goto B975;
      984: goto B984;
      986: goto B986;
      992: goto B992;
      1002: goto B1002;
      1007: goto B1007;
      1010: goto B1010;
      1024: goto B1024;
      1038: goto B1038;
      1051: goto B1051;
      1062: goto B1062;
      1073: goto B1073;
      1075: goto B1075;
      1081: goto B1081;
      1091: goto B1091;
      1097: goto B1097;
      1104: goto B1104;
      1107: goto B1107;
      1120: goto B1120;
      1127: goto B1127;
      1139: goto B1139;
      1154: goto B1154;
      1160: goto B1160;
      1171: goto B1171;
      1177: goto B1177;
      1183: goto B1183;
      1194: goto B1194;
      1197: goto B1197;
      1203: goto B1203;
      1216: goto B1216;
      1222: goto B1222;
      1233: goto B1233;
      1239: goto B1239;
      1245: goto B1245;
      1256: goto B1256;
      1264: goto B1264;
      1274: goto B1274;
      1279: goto B1279;
    else D.Trap('invalid continuation') end;
  B408:
    D.SaveValues();
    D.Reserve(17);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+24)] := 2147483520;
    PC := 433;
    D.Enter(6,D.Frame^);
    Exit;
  B433:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(442); goto B442 end else begin D.Step(436); goto B436 end;
  B436:
    D.Words[D.Check(D.Frame^+25)] := 92;
    begin D.Step(446); goto B446 end;
  B442:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+25)] := v1;
    begin D.Step(446); goto B446 end;
  B446:
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+15);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(1);
    PC := 463;
    D.Invoke(D.Target(2),3);
    Exit;
  B463:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=0 then begin D.Step(482); goto B482 end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(8);
    PC := 480;
    D.Invoke(D.Target(2),3);
    Exit;
  B480:
    begin D.Step(493); goto B493 end;
  B482:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(493); goto B493 end;
  B493:
    D.Words[D.Check(D.Frame^+21)] := 0;
    D.Words[D.Check(D.Frame^+26)] := 7;
    begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+21)] := v4;
    v5 := D.Words[D.Check(D.Frame^+26)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(499); goto B499 end else begin D.Step(518); goto B518 end;
  B518:
    D.Words[D.Check(D.Frame^+21)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+26)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(577); goto B577 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+25)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(565); goto B565 end else begin D.Step(540); goto B540 end;
  B540:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+23)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+23)];
    v7 := SarLongInt(v6,5 and 31);
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+23)];
    v10 := v9 and (31);
    if (v10<0) or (v10>31) then D.Trap('range');
    v11 := D.Check(v8);
    if Cardinal(v10)>31 then D.Trap('set element');
    D.Words[v11] := D.Words[v11] or (1 shl v10);
    begin D.Step(565); goto B565 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := D.Words[D.Check(D.Frame^+26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(529); goto B529 end else begin D.Step(577); goto B577 end;
  B577:
    D.Words[D.Check(D.Frame^+21)] := 0;
    D.Words[D.Check(D.Frame^+20)] := 0;
    begin D.Step(583); goto B583 end;
  B583:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(599); goto B599 end end else begin D.Step(590); goto B590 end;
  B590:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 1446; Exit end else begin D.Step(603); goto B603 end;
  B603:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+19)] := v4;
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(644); goto B644 end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(583); goto B583 end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(583); goto B583 end else begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(619); goto B619 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := v1 and (31);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v6) shr (v2 and 31)));
    if v7=0 then begin D.Step(781); goto B781 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Check(D.Frame^+24);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 665;
    D.Enter(8,D.Frame^);
    Exit;
  B665:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(668); goto B668 end;
  B668:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(583); goto B583 end else begin D.Step(675); goto B675 end;
  B675:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(583); goto B583 end else begin D.Step(685); goto B685 end;
  B685:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(583); goto B583 end else begin D.Step(698); goto B698 end;
  B698:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+25)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(746); goto B746 end else begin D.Step(711); goto B711 end;
  B711:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(746); goto B746 end else begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^-4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+18)] := v5;
    v6 := Ord(v5 = 32);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(741); goto B741 end end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Argument();
    if v1=0 then begin D.Step(746); goto B746 end else begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+23)] := v4;
    v5 := D.Words[D.Check(D.Frame^+24)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+23)];
    v8 := SarLongInt(v7,5 and 31);
    if (v8<0) or (v8>7) then D.Trap('range');
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+23)];
    v11 := v10 and (31);
    if (v11<0) or (v11>31) then D.Trap('range');
    v12 := D.Check(v9);
    if Cardinal(v11)>31 then D.Trap('set element');
    D.Words[v12] := D.Words[v12] or (1 shl v11);
    v13 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v13)],1);
    begin D.Step(668); goto B668 end;
  B781:
    D.Words[D.Check(D.Frame^+20)] := 0;
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(846); goto B846 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(846); goto B846 end else begin D.Step(798); goto B798 end;
  B798:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^-4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+18)] := v5;
    D.Words[D.Check(D.Frame^+23)] := v5;
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := Ord(v6 = 32);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(841); goto B841 end end else begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(841); goto B841 end end else begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := v1 and (31);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+23)];
    v5 := SarLongInt(v4,5 and 31);
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v6) shr (v2 and 31)));
    D.ResultWord(v7);
    begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Argument();
    if v1=0 then begin D.Step(846); goto B846 end else begin D.Step(843); goto B843 end;
  B843:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(846); goto B846 end;
  B846:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := D.Words[D.Check(D.Frame^-4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 859;
    D.Enter(10,D.Frame^);
    Exit;
  B859:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(869); goto B869 end;
  B869:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(880); goto B880 end;
  B880:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(908); goto B908 end end else begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Words[D.Check(D.Frame^-2)];
    if v1=0 then begin D.Step(911); goto B911 end else begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 61);
    D.ResultWord(v5);
    begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+25)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(846); goto B846 end else begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(846); goto B846 end else begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^-4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+18)] := v5;
    v6 := Ord(v5 = 32);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(961); goto B961 end end else begin D.Step(949); goto B949 end;
  B949:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+25)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(961); goto B961 end end else begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 = 61);
    D.ResultWord(v2);
    begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Argument();
    if v1=0 then begin D.Step(846); goto B846 end else begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(846); goto B846 end;
  B968:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(984); goto B984 end end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(984); goto B984 end;
  B984:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1010); goto B1010 end else begin D.Step(986); goto B986 end;
  B986:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 992;
    D.Enter(10,D.Frame^);
    Exit;
  B992:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+15);
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1002;
    D.Invoke(D.Target(2),3);
    Exit;
  B1002:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1007;
    D.Enter(12,D.Frame^);
    Exit;
  B1007:
    begin PC := 1446; Exit end;
  B1010:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 61);
    if v5=0 then begin PC := 1432; Exit end else begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(16);
    D.ResultWord(1);
    PC := 1038;
    D.Invoke(D.Target(2),3);
    Exit;
  B1038:
    D.Words[D.Check(D.Frame^+23)] := 0;
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    v4 := Ord(v2 > v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1073); goto B1073 end end else begin D.Step(1051); goto B1051 end;
  B1051:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1073); goto B1073 end end else begin D.Step(1062); goto B1062 end;
  B1062:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    D.ResultWord(v5);
    begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1075); goto B1075 end;
  B1075:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+23);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1081;
    D.Enter(10,D.Frame^);
    Exit;
  B1081:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := D.Words[D.Check(D.Frame^+23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1091;
    D.Invoke(D.Target(2),3);
    Exit;
  B1091:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1097;
    D.Enter(10,D.Frame^);
    Exit;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1104;
    D.Enter(9,D.Frame^);
    Exit;
  B1104:
    begin PC := 1384; Exit end;
  B1107:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+25)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1127); goto B1127 end;
  B1127:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^-4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    if v5=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1139); goto B1139 end;
  B1139:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^-4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+17)] := v5;
    D.Words[D.Check(D.Frame^+22)] := 0;
    begin D.Step(1154); goto B1154 end;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1160); goto B1160 end;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.Check(D.Frame^+22);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(1154); goto B1154 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1197); goto B1197 end;
  B1197:
    D.Words[D.Check(D.Frame^+17)] := 32;
    begin PC := 1283; Exit end;
  B1203:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+17)] := v4;
    D.Words[D.Check(D.Frame^+22)] := 0;
    begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1239); goto B1239 end else begin D.Step(1222); goto B1222 end;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1239); goto B1239 end else begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Check(D.Frame^+22);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(1216); goto B1216 end;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1279); goto B1279 end else begin D.Step(1245); goto B1245 end;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1279); goto B1279 end else begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1264); goto B1264 end;
  B1264:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+17)] := v5;
    begin D.Step(1274); goto B1274 end;
  B1274:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin PC := 1283; Exit end;
  B1279:
    D.Words[D.Check(D.Frame^+17)] := 32;
    begin PC := 1283; Exit end;
  end;
  procedure Routine7_1;
  label B1283, B1290, B1300, B1313, B1326, B1333, B1348, B1361, B1363, B1366, B1379, B1384, B1397, B1400, B1406, B1416, B1422, B1429, B1432, B1438, B1443, B1446, B1450, B1456, B1466, B1467, B1476, B1477, B1490;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1283: goto B1283;
      1290: goto B1290;
      1300: goto B1300;
      1313: goto B1313;
      1326: goto B1326;
      1333: goto B1333;
      1348: goto B1348;
      1361: goto B1361;
      1363: goto B1363;
      1366: goto B1366;
      1379: goto B1379;
      1384: goto B1384;
      1397: goto B1397;
      1400: goto B1400;
      1406: goto B1406;
      1416: goto B1416;
      1422: goto B1422;
      1429: goto B1429;
      1432: goto B1432;
      1438: goto B1438;
      1443: goto B1443;
      1446: goto B1446;
      1450: goto B1450;
      1456: goto B1456;
      1466: goto B1466;
      1467: goto B1467;
      1476: goto B1476;
      1477: goto B1477;
      1490: goto B1490;
    else D.Trap('invalid continuation') end;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1384); goto B1384 end else begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1384); goto B1384 end else begin D.Step(1300); goto B1300 end;
  B1300:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1384); goto B1384 end else begin D.Step(1313); goto B1313 end;
  B1313:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+25)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1326); goto B1326 end;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^-4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^-4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := Ord(v5 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1361); goto B1361 end end else begin D.Step(1348); goto B1348 end;
  B1348:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^-4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := D.Words[D.Check(D.Frame^+25)];
    v7 := Ord(v5 = v6);
    D.ResultWord(v7);
    begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1363); goto B1363 end;
  B1363:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := D.Words[D.Check(D.Frame^-4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v3)];
    v6 := D.Check(D.Frame^+23);
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1379;
    D.Enter(10,D.Frame^);
    Exit;
  B1379:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1283); goto B1283 end;
  B1384:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := D.Words[D.Check(D.Frame^-4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.Check(D.Frame^+21);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1400); goto B1400 end;
  B1400:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+23);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1406;
    D.Enter(10,D.Frame^);
    Exit;
  B1406:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    v3 := D.Words[D.Check(D.Frame^+23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1416;
    D.Invoke(D.Target(2),3);
    Exit;
  B1416:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1422;
    D.Enter(10,D.Frame^);
    Exit;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1429;
    D.Enter(9,D.Frame^);
    Exit;
  B1429:
    begin PC := 583; Exit end;
  B1432:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1438;
    D.Enter(10,D.Frame^);
    Exit;
  B1438:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1443;
    D.Enter(12,D.Frame^);
    Exit;
  B1443:
    begin PC := 583; Exit end;
  B1446:
    v1 := D.Words[D.Check(D.Frame^-1)];
    if v1=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1450); goto B1450 end;
  B1450:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1467); goto B1467 end else begin D.Step(1456); goto B1456 end;
  B1456:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 1466;
    D.Invoke(D.Target(2),3);
    Exit;
  B1466:
    D.ReturnFrame();
    Exit;
  B1467:
    v1 := D.Global(2);
    v2 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 1476;
    D.Invoke(D.Target(2),3);
    Exit;
  B1476:
    D.ReturnFrame();
    Exit;
  B1477:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 1490;
    D.Invoke(D.Target(2),3);
    Exit;
  B1490:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Check(D.Frame^+12);
    D.ForwardWords(v4,v5,2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1502, B1510, B1513, B1515, B1518, B1533, B1544, B1571, B1580;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1502: goto B1502;
      1510: goto B1510;
      1513: goto B1513;
      1515: goto B1515;
      1518: goto B1518;
      1533: goto B1533;
      1544: goto B1544;
      1571: goto B1571;
      1580: goto B1580;
    else D.Trap('invalid continuation') end;
  B1502:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1513); goto B1513 end end else begin D.Step(1510); goto B1510 end;
  B1510:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1518); goto B1518 end else begin D.Step(1515); goto B1515 end;
  B1515:
    D.Trap('TRAP 79');
    Exit;
  B1518:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1533;
    D.Invoke(D.Target(2),3);
    Exit;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1544); goto B1544 end;
  B1544:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Global(3)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Int64(v8) + (v8));
    v11 := LongInt(Int64(v6) + (v10));
    D.ForwardWords(v5,v11,2);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(1544); goto B1544 end else begin D.Step(1571); goto B1571 end;
  B1571:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 1580;
    D.Invoke(D.Target(2),3);
    Exit;
  B1580:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1581, B1590, B1596, B1601, B1606, B1609, B1611, B1612, B1623, B1645, B1671, B1682, B1699, B1711, B1739, B1748, B1767, B1772, B1796, B1805;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1581: goto B1581;
      1590: goto B1590;
      1596: goto B1596;
      1601: goto B1601;
      1606: goto B1606;
      1609: goto B1609;
      1611: goto B1611;
      1612: goto B1612;
      1623: goto B1623;
      1645: goto B1645;
      1671: goto B1671;
      1682: goto B1682;
      1699: goto B1699;
      1711: goto B1711;
      1739: goto B1739;
      1748: goto B1748;
      1767: goto B1767;
      1772: goto B1772;
      1796: goto B1796;
      1805: goto B1805;
    else D.Trap('invalid continuation') end;
  B1581:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1596); goto B1596 end else begin D.Step(1590); goto B1590 end;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1596); goto B1596 end;
  B1596:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1609); goto B1609 end end else begin D.Step(1601); goto B1601 end;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 > v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1609); goto B1609 end end else begin D.Step(1606); goto B1606 end;
  B1606:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1609); goto B1609 end;
  B1609:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1612); goto B1612 end else begin D.Step(1611); goto B1611 end;
  B1611:
    D.ReturnFrame();
    Exit;
  B1612:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1645); goto B1645 end else begin D.Step(1623); goto B1623 end;
  B1623:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v1) + (v7));
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(1623); goto B1623 end else begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(3)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Int64(v8) + (v8));
    v11 := LongInt(Int64(v7) + (v10));
    v12 := LongInt(Int64(v11) + (1));
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v13) + (1));
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(1);
    PC := 1671;
    D.Invoke(D.Target(2),3);
    Exit;
  B1671:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1748); goto B1748 end else begin D.Step(1682); goto B1682 end;
  B1682:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    D.Bytes[D.ByteIndex(v8,v6)] := Byte(32);
    v9 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v9)],1);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1699); goto B1699 end;
  B1699:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v1 < v7);
    if v8=0 then begin D.Step(1739); goto B1739 end else begin D.Step(1711); goto B1711 end;
  B1711:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Global(3)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := LongInt(Int64(v10) + (v10));
    v13 := LongInt(Int64(v9) + (v12));
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Check(v13);
    if (v14<0) or (v14>D.Words[D.Check(v15+1)]) then D.Trap('dynamic array range');
    v16 := D.Words[v15];
    v17 := D.Bytes[D.ByteIndex(v16,v14)];
    D.Bytes[D.ByteIndex(v8,v6)] := Byte(v17);
    v18 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v18)],1);
    v19 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v19)],1);
    begin D.Step(1699); goto B1699 end;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1682); goto B1682 end else begin D.Step(1748); goto B1748 end;
  B1748:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    D.Bytes[D.ByteIndex(v8,v6)] := Byte(0);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+7)] := v12;
    begin D.Step(1767); goto B1767 end;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1796); goto B1796 end else begin D.Step(1772); goto B1772 end;
  B1772:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(3)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Int64(v7) + (v7));
    v10 := LongInt(Int64(v6) + (v9));
    D.ForwardWords(v5,v10,2);
    v11 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v12)],1);
    begin D.Step(1767); goto B1767 end;
  B1796:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 1805;
    D.Invoke(D.Target(2),3);
    Exit;
  B1805:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1806, B1814, B1819, B1825, B1830, B1835, B1849;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1806: goto B1806;
      1814: goto B1814;
      1819: goto B1819;
      1825: goto B1825;
      1830: goto B1830;
      1835: goto B1835;
      1849: goto B1849;
    else D.Trap('invalid continuation') end;
  B1806:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1814); goto B1814 end;
  B1814:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1830); goto B1830 end else begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1830); goto B1830 end else begin D.Step(1825); goto B1825 end;
  B1825:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1814); goto B1814 end;
  B1830:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1849); goto B1849 end end else begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (31);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,5 and 31);
    if (v6<0) or (v6>7) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v7) shr (v2 and 31)));
    D.ResultWord(v8);
    begin D.Step(1849); goto B1849 end;
  B1849:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1850, B1863, B1868, B1876, B1883, B1888, B1896, B1902;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1850: goto B1850;
      1863: goto B1863;
      1868: goto B1868;
      1876: goto B1876;
      1883: goto B1883;
      1888: goto B1888;
      1896: goto B1896;
      1902: goto B1902;
    else D.Trap('invalid continuation') end;
  B1850:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    begin D.Step(1863); goto B1863 end;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1883); goto B1883 end else begin D.Step(1868); goto B1868 end;
  B1868:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v1)+0)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1883); goto B1883 end else begin D.Step(1876); goto B1876 end;
  B1876:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1863); goto B1863 end;
  B1883:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1896); goto B1896 end else begin D.Step(1888); goto B1888 end;
  B1888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (2));
    D.ForwardWords(v1,v3,2);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1902;
    D.Invoke(D.Target(3),1);
    Exit;
  B1902:
    v1 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1906, B1921, B1924, B1926, B1938;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1906: goto B1906;
      1921: goto B1921;
      1924: goto B1924;
      1926: goto B1926;
      1938: goto B1938;
    else D.Trap('invalid continuation') end;
  B1906:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(D.Frame^+7);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1921;
    D.Enter(4,D.Frame^);
    Exit;
  B1921:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1924); goto B1924 end;
  B1924:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1926:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(D.Frame^+9);
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1938;
    D.Invoke(D.Target(1),15);
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1940, B1955, B1970, B1979, B1988, B1993, B2004, B2006, B2011, B2027, B2036, B2042, B2044;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1940: goto B1940;
      1955: goto B1955;
      1970: goto B1970;
      1979: goto B1979;
      1988: goto B1988;
      1993: goto B1993;
      2004: goto B2004;
      2006: goto B2006;
      2011: goto B2011;
      2027: goto B2027;
      2036: goto B2036;
      2042: goto B2042;
      2044: goto B2044;
    else D.Trap('invalid continuation') end;
  B1940:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1979); goto B1979 end else begin D.Step(1955); goto B1955 end;
  B1955:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1970;
    D.Invoke(D.Target(2),3);
    Exit;
  B1970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1955); goto B1955 end else begin D.Step(1979); goto B1979 end;
  B1979:
    v1 := D.Global(2);
    v2 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 1988;
    D.Invoke(D.Target(2),3);
    Exit;
  B1988:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2006); goto B2006 end else begin D.Step(1993); goto B1993 end;
  B1993:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Words[D.Global(5)] := v3;
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v4);
    D.ResultWord(10);
    PC := 2004;
    D.Invoke(D.Target(2),2);
    Exit;
  B2004:
    begin D.Step(1988); goto B1988 end;
  B2006:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2044); goto B2044 end else begin D.Step(2011); goto B2011 end;
  B2011:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Global(4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2027;
    D.Invoke(D.Target(2),3);
    Exit;
  B2027:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 2036;
    D.Invoke(D.Target(2),3);
    Exit;
  B2036:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2042;
    D.Invoke(D.Target(2),2);
    Exit;
  B2042:
    begin D.Step(2006); goto B2006 end;
  B2044:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B2045, B2063, B2068, B2091, B2093;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2045: goto B2045;
      2063: goto B2063;
      2068: goto B2068;
      2091: goto B2091;
      2093: goto B2093;
    else D.Trap('invalid continuation') end;
  B2045:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(3),1);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    PC := 2063;
    D.Invoke(D.Target(3),1);
    Exit;
  B2063:
    v1 := D.ExternalWord(D.Target(3),2);
    if v1=0 then begin D.Step(2093); goto B2093 end else begin D.Step(2068); goto B2068 end;
  B2068:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.Words[D.Check(Int64(v1)+3)] := 1;
    v4 := D.Pool()+2;
    v5 := D.Pool()+3;
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 2091;
    D.Enter(7,D.Frame^);
    Exit;
  B2091:
    D.Release(4);
    begin D.Step(2093); goto B2093 end;
  B2093:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2094, B2111, B2127, B2131;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2094: goto B2094;
      2111: goto B2111;
      2127: goto B2127;
      2131: goto B2131;
    else D.Trap('invalid continuation') end;
  B2094:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    v2 := D.ExternalWord(D.Target(2),5);
    D.Words[D.Global(6)] := v2;
    D.ResultWord(2);
    PC := 2111;
    D.Invoke(D.Target(2),7);
    Exit;
  B2111:
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    PC := 2127;
    D.Enter(13,D.Frame^);
    Exit;
  B2127:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 2131;
    D.Invoke(D.Target(2),7);
    Exit;
  B2131:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    56..117: Routine8;
    129..218: Routine9;
    222..246: Routine10;
    255..266: Routine11;
    267..407: Routine12;
    408..1279: Routine7;
    1283..1490: Routine7_1;
    1502..1580: Routine1;
    1581..1805: Routine2;
    1806..1849: Routine3;
    1850..1902: Routine4;
    1906..1938: Routine5;
    1940..2044: Routine6;
    2045..2093: Routine13;
    2094..2131: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
