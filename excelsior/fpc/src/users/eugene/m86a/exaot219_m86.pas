unit ExAot219_m86;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/m86.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init219(var Image: TCodeModule);
procedure Run219(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init219(var Image: TCodeModule);
  const DataBytes: array[0..1023] of Byte = (
    109,56,54,0,92,110,0,0,37,46,55,57,115,92,110,0,42,42,42,32,37,115,32,37,36,52,100,46,37,36,51,100,
    32,42,42,42,32,37,115,32,42,42,42,92,110,0,0,0,92,110,0,0,67,111,109,112,105,108,97,116,105,111,110,32,
    97,98,111,114,116,101,100,46,46,46,92,110,0,0,0,0,92,110,0,0,101,114,114,111,114,115,58,32,37,100,32,32,
    108,105,110,101,115,32,37,100,32,32,32,116,105,109,101,32,32,37,36,50,100,99,112,32,43,32,37,36,50,100,105,111,
    92,110,0,0,108,105,110,101,115,32,37,100,32,32,32,116,105,109,101,32,32,37,36,50,100,99,112,32,43,32,37,36,
    50,100,105,111,32,32,0,0,32,32,32,34,37,115,46,37,115,34,0,0,115,121,109,0,32,32,32,34,37,115,46,37,
    115,34,32,37,100,32,98,121,116,101,115,0,111,98,106,0,92,110,0,0,45,45,45,45,45,45,45,45,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,92,110,0,0,0,102,105,108,101,
    115,32,37,100,32,32,108,105,110,101,115,32,37,100,32,32,116,105,109,101,32,99,112,117,37,36,50,100,58,37,36,50,
    100,32,32,105,111,37,36,50,100,58,37,36,50,100,32,32,115,112,101,101,100,32,37,100,32,108,47,109,0,0,0,0,
    32,32,99,111,100,101,32,37,100,32,98,121,116,101,115,0,92,110,0,0,92,114,0,0,37,115,46,115,121,109,92,114,
    0,0,0,0,92,114,0,0,37,100,92,114,0,0,0,0,42,37,100,42,32,37,115,32,32,37,100,0,37,115,32,32,
    37,100,0,0,37,115,32,91,37,100,44,37,115,93,32,34,37,115,34,92,110,0,0,0,37,115,32,91,37,100,112,44,
    37,115,93,32,34,37,115,34,92,110,0,0,37,115,32,32,37,100,0,0,46,109,0,0,109,99,70,76,65,71,83,0,
    32,32,34,109,56,54,34,32,77,111,100,117,108,97,45,50,32,99,111,109,112,105,108,101,114,32,102,111,114,32,73,110,
    116,101,108,32,120,56,54,32,109,105,99,114,111,112,114,111,99,101,115,115,111,114,115,46,92,110,0,0,117,115,97,103,
    101,58,92,110,0,0,0,0,32,32,109,56,54,32,60,102,105,108,101,32,110,97,109,101,62,32,91,60,107,101,121,115,
    62,93,92,110,0,0,0,0,107,101,121,115,58,92,110,0,32,32,109,99,67,80,85,32,32,32,32,32,99,112,117,32,
    116,121,112,101,58,32,56,54,44,49,56,54,44,50,56,54,44,50,56,54,112,44,51,56,54,44,51,56,54,112,92,110,
    0,0,0,0,32,32,109,99,69,82,82,76,73,77,32,32,101,114,114,111,114,115,32,108,105,109,105,116,92,110,0,0,
    32,32,109,99,79,85,84,32,32,32,32,32,111,117,116,112,117,116,32,100,105,114,101,99,116,111,114,121,32,110,97,109,
    101,92,110,0,32,32,109,99,84,69,88,84,32,32,32,32,115,111,117,114,99,101,32,100,105,114,101,99,116,111,114,121,
    32,110,97,109,101,92,110,0,32,32,109,99,83,89,77,32,32,32,32,32,100,105,114,101,99,116,111,114,121,32,110,97,
    109,101,32,102,111,114,32,115,121,109,46,32,102,105,108,101,115,92,110,0,32,32,109,99,70,76,65,71,83,32,32,32,
    99,111,109,112,105,108,101,114,32,111,112,116,105,111,110,115,92,110,0,0,109,99,83,89,77,0,0,0,109,99,79,85,
    84,0,0,0,109,99,84,69,88,84,0,0,109,99,69,82,82,76,73,77,0,0,0,0,109,99,67,80,85,0,0,0,
    56,54,0,0,49,56,54,0,50,56,54,0,50,56,54,112,0,0,0,0,51,56,54,0,51,56,54,112,0,0,0,0,
    87,97,114,110,105,110,103,58,32,105,108,108,101,103,97,108,32,118,97,108,117,101,32,111,102,32,109,99,67,80,85,58,
    32,37,115,46,92,110,0,0,199,5,0,0,56,0,0,0,72,1,0,0,94,1,0,0,156,1,0,0,175,1,0,0,
    62,2,0,0,168,2,0,0,229,2,0,0,247,2,0,0,129,3,0,0,74,4,0,0,142,4,0,0,90,5,0,0,
    18,0,0,0,96,1,0,0,17,0,0,0,20,0,0,0,4,0,0,0,8,0,0,0,2,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'm86'; Path := Name+'.pas';
    Pool := 234; Procs := 14; Code := Procs;
    Multi := 4; Extra := 444;
    Globals := 44; SetLength(Imports,14);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 213;
    Imports[1].Target := 204;
    Imports[2].Target := 227;
    Imports[3].Target := 234;
    Imports[4].Target := 226;
    Imports[5].Target := 231;
    Imports[6].Target := 222;
    Imports[7].Target := 45;
    Imports[8].Target := 46;
    Imports[9].Target := 43;
    Imports[10].Target := 36;
    Imports[11].Target := 41;
    Imports[12].Target := 7;
    Imports[13].Target := 34;
  end end;

procedure Run219(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B56, B66, B67, B69, B77, B100, B152, B157, B162, B172, B184, B188, B193, B198, B209, B211, B215, B228, B230, B274, B284, B288, B299, B301, B307, B312, B317, B327;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      56: goto B56;
      66: goto B66;
      67: goto B67;
      69: goto B69;
      77: goto B77;
      100: goto B100;
      152: goto B152;
      157: goto B157;
      162: goto B162;
      172: goto B172;
      184: goto B184;
      188: goto B188;
      193: goto B193;
      198: goto B198;
      209: goto B209;
      211: goto B211;
      215: goto B215;
      228: goto B228;
      230: goto B230;
      274: goto B274;
      284: goto B284;
      288: goto B288;
      299: goto B299;
      301: goto B301;
      307: goto B307;
      312: goto B312;
      317: goto B317;
      327: goto B327;
    else D.Trap('invalid continuation') end;
  B56:
    D.Reserve(3);
    v1 := D.Reserve(22);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(67); goto B67 end else begin D.Step(66); goto B66 end;
  B66:
    D.ReturnFrame();
    Exit;
  B67:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(69); goto B69 end;
  B69:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 = v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(162); goto B162 end else begin D.Step(77); goto B77 end;
  B77:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*22);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(18)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v7)*22);
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := Ord(v4 > v9);
    if v10=0 then begin D.Step(157); goto B157 end else begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*22);
    D.ForwardWords(v1,v4,22);
    v5 := D.Words[D.Global(18)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*22);
    v8 := D.Words[D.Global(18)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (1));
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := D.Check(Int64(v8)+Int64(v10)*22);
    D.ForwardWords(v7,v11,22);
    v12 := D.Words[D.Global(18)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (1));
    if (v14<0) or (v14>15) then D.Trap('range');
    v15 := D.Check(Int64(v12)+Int64(v14)*22);
    v16 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v15,v16,22);
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := Ord(v17 > 0);
    if v18=0 then begin D.Step(69); goto B69 end else begin D.Step(152); goto B152 end;
  B152:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(69); goto B69 end;
  B157:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(69); goto B69 end;
  B162:
    v1 := D.Pool()+1;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 172;
    D.Invoke(D.Target(2),5);
    Exit;
  B172:
    v1 := D.Global(5);
    v2 := D.Words[D.Global(2)];
    v3 := D.ExternalWord(D.Target(10),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 184;
    D.Invoke(D.Target(13),1);
    Exit;
  B184:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    PC := 193;
    D.IndirectCall();
    Exit;
  B193:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(209); goto B209 end end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*22);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v1 = v5);
    D.ResultWord(v6);
    begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Argument();
    if v1=0 then begin D.Step(301); goto B301 end else begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(230); goto B230 end else begin D.Step(215); goto B215 end;
  B215:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 228;
    D.Invoke(D.Target(2),5);
    Exit;
  B228:
    D.Release(1);
    begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    D.Store(v3);
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*22);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    v8 := D.Words[D.Global(18)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*22);
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.Store(v11);
    v12 := D.Words[D.Global(18)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Check(Int64(v12)+Int64(v13)*22);
    v15 := LongInt(Int64(v14) + (2));
    D.Store(v15);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 274;
    D.Invoke(D.Target(2),5);
    Exit;
  B274:
    D.Release(4);
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 = v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(299); goto B299 end end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(230); goto B230 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*22);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v1 <> v5);
    D.ResultWord(v6);
    begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Argument();
    if v1=0 then begin D.Step(230); goto B230 end else begin D.Step(301); goto B301 end;
  B301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(312); goto B312 end else begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(188); goto B188 end;
  B312:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 317;
    D.Invoke(D.Target(13),2);
    Exit;
  B317:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 327;
    D.Invoke(D.Target(2),5);
    Exit;
  B327:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B328, B333, B334, B345, B349;
  var v1, v2: LongInt;
  begin
    case PC of
      328: goto B328;
      333: goto B333;
      334: goto B334;
      345: goto B345;
      349: goto B349;
    else D.Trap('invalid continuation') end;
  B328:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 333;
    D.Invoke(D.Target(13),2);
    Exit;
  B333:
    PC := 334;
    D.Enter(1,D.Frame^);
    Exit;
  B334:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 345;
    D.Invoke(D.Target(2),5);
    Exit;
  B345:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B349:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B350, B396, B406, B411;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      350: goto B350;
      396: goto B396;
      406: goto B406;
      411: goto B411;
    else D.Trap('invalid continuation') end;
  B350:
    D.SaveValues();
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*22);
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(18)];
    v6 := D.Words[D.Global(7)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*22);
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+1)] := v8;
    v9 := D.Reserve(2);
    v10 := D.Words[D.Global(18)];
    v11 := D.Words[D.Global(7)];
    if (v11<0) or (v11>15) then D.Trap('range');
    v12 := D.Check(Int64(v10)+Int64(v11)*22);
    v13 := LongInt(Int64(v12) + (2));
    D.Words[D.Check(Int64(v9)+1)] := v13;
    D.Words[D.Check(Int64(v9)+0)] := 79;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 396;
    D.Invoke(D.Target(1),4);
    Exit;
  B396:
    D.Release(2);
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(411); goto B411 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.ExternalWord(D.Target(10),6);
    D.Store(v1);
    PC := 411;
    D.IndirectCall();
    Exit;
  B411:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B412, B420, B430;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      412: goto B412;
      420: goto B420;
      430: goto B430;
    else D.Trap('invalid continuation') end;
  B412:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 420;
    D.Invoke(D.Target(2),5);
    Exit;
  B420:
    v1 := D.Pool()+20;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 430;
    D.Invoke(D.Target(2),5);
    Exit;
  B430:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B431, B469, B488, B491, B508, B516, B534, B538, B561, B563, B573;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      431: goto B431;
      469: goto B469;
      488: goto B488;
      491: goto B491;
      508: goto B508;
      516: goto B516;
      534: goto B534;
      538: goto B538;
      561: goto B561;
      563: goto B563;
      573: goto B573;
    else D.Trap('invalid continuation') end;
  B431:
    v1 := D.Global(12);
    v2 := D.Words[D.Global(11)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(14);
    v4 := D.Words[D.Global(13)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Global(10);
    v6 := D.Words[D.Global(9)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Global(15);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Global(16);
    v9 := D.ExternalWord(D.Target(8),7);
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Words[D.Global(11)];
    v11 := KronosDivide(v10,1000,kdDiv);
    D.Words[D.Global(11)] := v11;
    v12 := D.Words[D.Global(13)];
    v13 := KronosDivide(v12,1000,kdDiv);
    D.Words[D.Global(13)] := v13;
    v14 := D.Words[D.Global(7)];
    v15 := Ord(v14 > 0);
    if v15=0 then begin D.Step(491); goto B491 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Pool()+21;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    v4 := D.Words[D.Global(9)];
    D.Store(v4);
    v5 := D.Words[D.Global(11)];
    D.Store(v5);
    v6 := D.Words[D.Global(13)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(46);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 488;
    D.Invoke(D.Target(2),5);
    Exit;
  B488:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B491:
    v1 := D.Pool()+33;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    v4 := D.Words[D.Global(11)];
    D.Store(v4);
    v5 := D.Words[D.Global(13)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 508;
    D.Invoke(D.Target(2),5);
    Exit;
  B508:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(538); goto B538 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Pool()+42;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),5);
    D.Store(v3);
    v4 := D.Pool()+45;
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 534;
    D.Invoke(D.Target(2),5);
    Exit;
  B534:
    D.Release(2);
    begin D.Step(563); goto B563 end;
  B538:
    v1 := D.Pool()+46;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),5);
    D.Store(v3);
    v4 := D.Pool()+51;
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(8),7);
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 561;
    D.Invoke(D.Target(2),5);
    Exit;
  B561:
    D.Release(3);
    begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Pool()+52;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 573;
    D.Invoke(D.Target(2),5);
    Exit;
  B573:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B574, B591, B593, B604, B646, B654, B667, B669, B679;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      574: goto B574;
      591: goto B591;
      593: goto B593;
      604: goto B604;
      646: goto B646;
      654: goto B654;
      667: goto B667;
      669: goto B669;
      679: goto B679;
    else D.Trap('invalid continuation') end;
  B574:
    v1 := D.Words[D.Global(12)];
    v2 := KronosDivide(v1,1000,kdDiv);
    D.Words[D.Global(12)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := KronosDivide(v3,1000,kdDiv);
    D.Words[D.Global(14)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := Ord(v5 <= 0);
    if v6=0 then begin D.Step(593); goto B593 end else begin D.Step(591); goto B591 end;
  B591:
    D.Words[D.Global(12)] := 1;
    begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Pool()+53;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(69);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 604;
    D.Invoke(D.Target(2),5);
    Exit;
  B604:
    v1 := D.Pool()+71;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(15)];
    D.Store(v3);
    v4 := D.Words[D.Global(10)];
    D.Store(v4);
    v5 := D.Words[D.Global(12)];
    v6 := KronosDivide(v5,60,kdDiv);
    D.Store(v6);
    v7 := D.Words[D.Global(12)];
    v8 := KronosDivide(v7,60,kdMod);
    D.Store(v8);
    v9 := D.Words[D.Global(14)];
    v10 := KronosDivide(v9,60,kdDiv);
    D.Store(v10);
    v11 := D.Words[D.Global(14)];
    v12 := KronosDivide(v11,60,kdMod);
    D.Store(v12);
    v13 := D.Words[D.Global(10)];
    v14 := LongInt(Int64(v13) * (60));
    v15 := D.Words[D.Global(12)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v14,v15,kdDiv);
    D.Store(v16);
    D.ResultWord(v1);
    D.ResultWord(64);
    D.ResultWord(v2);
    D.ResultWord(6);
    PC := 646;
    D.Invoke(D.Target(2),5);
    Exit;
  B646:
    D.Release(7);
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(669); goto B669 end else begin D.Step(654); goto B654 end;
  B654:
    v1 := D.Pool()+88;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(16)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 667;
    D.Invoke(D.Target(2),5);
    Exit;
  B667:
    D.Release(1);
    begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Pool()+92;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 679;
    D.Invoke(D.Target(2),5);
    Exit;
  B679:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B680, B686, B690, B693, B701, B706, B709, B712, B722, B726, B738, B740;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      680: goto B680;
      686: goto B686;
      690: goto B690;
      693: goto B693;
      701: goto B701;
      706: goto B706;
      709: goto B709;
      712: goto B712;
      722: goto B722;
      726: goto B726;
      738: goto B738;
      740: goto B740;
    else D.Trap('invalid continuation') end;
  B680:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(693); goto B693 end else begin D.Step(686); goto B686 end;
  B686:
    D.ResultWord(2);
    PC := 690;
    D.Invoke(D.Target(5),5);
    Exit;
  B690:
    v1 := D.Words[D.Global(11)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Global(11)] := v3;
    begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 701;
    D.Invoke(D.Target(13),1);
    Exit;
  B701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(740); goto B740 end else begin D.Step(706); goto B706 end;
  B706:
    PC := 709;
    D.Invoke(D.Target(6),7);
    Exit;
  B709:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(740); goto B740 end else begin D.Step(712); goto B712 end;
  B712:
    v1 := D.Pool()+93;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 722;
    D.Invoke(D.Target(2),5);
    Exit;
  B722:
    D.ResultWord(0);
    PC := 726;
    D.Invoke(D.Target(2),13);
    Exit;
  B726:
    v1 := D.Pool()+94;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 738;
    D.Invoke(D.Target(2),5);
    Exit;
  B738:
    D.Release(1);
    begin D.Step(740); goto B740 end;
  B740:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B741, B749, B753, B754, B758;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      741: goto B741;
      749: goto B749;
      753: goto B753;
      754: goto B754;
      758: goto B758;
    else D.Trap('invalid continuation') end;
  B741:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(754); goto B754 end else begin D.Step(749); goto B749 end;
  B749:
    D.ResultWord(2);
    PC := 753;
    D.Invoke(D.Target(5),5);
    Exit;
  B753:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 758;
    D.Invoke(D.Target(13),2);
    Exit;
  B758:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B759, B766, B776, B779, B782, B792, B796, B808, B810, B815, B847, B851, B880, B882, B896;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      759: goto B759;
      766: goto B766;
      776: goto B776;
      779: goto B779;
      782: goto B782;
      792: goto B792;
      796: goto B796;
      808: goto B808;
      810: goto B810;
      815: goto B815;
      847: goto B847;
      851: goto B851;
      880: goto B880;
      882: goto B882;
      896: goto B896;
    else D.Trap('invalid continuation') end;
  B759:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 766;
    D.IndirectCall();
    Exit;
  B766:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    v3 := v2 and (63);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(896); goto B896 end else begin D.Step(776); goto B776 end;
  B776:
    PC := 779;
    D.Invoke(D.Target(6),7);
    Exit;
  B779:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(810); goto B810 end else begin D.Step(782); goto B782 end;
  B782:
    v1 := D.Pool()+97;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 792;
    D.Invoke(D.Target(2),5);
    Exit;
  B792:
    D.ResultWord(0);
    PC := 796;
    D.Invoke(D.Target(2),13);
    Exit;
  B796:
    v1 := D.Pool()+98;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 808;
    D.Invoke(D.Target(2),5);
    Exit;
  B808:
    D.Release(1);
    begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(851); goto B851 end else begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+100;
    D.ResultWord(v4);
    D.ResultWord(11);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v5)+2)] := v8;
    D.RestoreValues(v5);
    D.ResultWord(2);
    PC := 847;
    D.Invoke(D.Target(1),4);
    Exit;
  B847:
    D.Release(5);
    begin D.Step(882); goto B882 end;
  B851:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+103;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 880;
    D.Invoke(D.Target(1),4);
    Exit;
  B880:
    D.Release(4);
    begin D.Step(882); goto B882 end;
  B882:
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 896;
    D.Invoke(D.Target(6),4);
    Exit;
  B896:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B897, B939, B942, B948, B976, B980, B1008, B1010, B1039, B1055, B1064, B1072, B1075, B1079, B1093, B1096, B1097;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      897: goto B897;
      939: goto B939;
      942: goto B942;
      948: goto B948;
      976: goto B976;
      980: goto B980;
      1008: goto B1008;
      1010: goto B1010;
      1039: goto B1039;
      1055: goto B1055;
      1064: goto B1064;
      1072: goto B1072;
      1075: goto B1075;
      1079: goto B1079;
      1093: goto B1093;
      1096: goto B1096;
      1097: goto B1097;
    else D.Trap('invalid continuation') end;
  B897:
    D.Reserve(2);
    v1 := D.Token(0,3);
    D.Words[D.ExternalAddress(D.Target(10),4)] := v1;
    v2 := D.Token(0,4);
    D.Words[D.ExternalAddress(D.Target(10),5)] := v2;
    v3 := D.Token(0,7);
    D.Words[D.ExternalAddress(D.Target(10),2)] := v3;
    v4 := D.Token(0,8);
    D.Words[D.ExternalAddress(D.Target(10),3)] := v4;
    v5 := D.Token(0,2);
    D.Words[D.ExternalAddress(D.Target(10),6)] := v5;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(9)] := 0;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Global(6)] := v7;
    PC := 939;
    D.Invoke(D.Target(6),7);
    Exit;
  B939:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1010); goto B1010 end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.ExternalWord(D.Target(12),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(980); goto B980 end else begin D.Step(948); goto B948 end;
  B948:
    v1 := D.Pool()+105;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),3);
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(12),13);
    v5 := LongInt(Int64(v4) * (100));
    v6 := D.Check(Int64(v5)+86);
    D.Store(v6);
    v7 := D.Words[D.Global(4)];
    D.Store(v7);
    v8 := D.Words[D.Global(2)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 976;
    D.Invoke(D.Target(2),5);
    Exit;
  B976:
    D.Release(4);
    begin D.Step(1010); goto B1010 end;
  B980:
    v1 := D.Pool()+110;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(8),3);
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(12),13);
    v5 := LongInt(Int64(v4) * (100));
    v6 := D.Check(Int64(v5)+86);
    D.Store(v6);
    v7 := D.Words[D.Global(4)];
    D.Store(v7);
    v8 := D.Words[D.Global(2)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1008;
    D.Invoke(D.Target(2),5);
    Exit;
  B1008:
    D.Release(4);
    begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+115;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 1039;
    D.Invoke(D.Target(1),4);
    Exit;
  B1039:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 1055;
    D.Invoke(D.Target(6),4);
    Exit;
  B1055:
    v1 := D.Words[D.Global(5)];
    v2 := D.Token(0,9);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.ResultWord(2);
    PC := 1064;
    D.Invoke(D.Target(5),5);
    Exit;
  B1064:
    v1 := D.Argument();
    D.Words[D.Global(13)] := v1;
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1072;
    D.Invoke(D.Target(8),1);
    Exit;
  B1072:
    PC := 1075;
    D.Invoke(D.Target(10),11);
    Exit;
  B1075:
    D.ResultWord(2);
    PC := 1079;
    D.Invoke(D.Target(5),5);
    Exit;
  B1079:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Global(11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(13)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Global(11)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Global(13)] := v8;
    PC := 1093;
    D.Invoke(D.Target(6),7);
    Exit;
  B1093:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1097); goto B1097 end else begin D.Step(1096); goto B1096 end;
  B1096:
    PC := 1097;
    D.Enter(5,D.Frame^);
    Exit;
  B1097:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1098, B1107, B1110, B1115, B1125, B1135, B1140, B1145, B1155, B1156, B1165;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1098: goto B1098;
      1107: goto B1107;
      1110: goto B1110;
      1115: goto B1115;
      1125: goto B1125;
      1135: goto B1135;
      1140: goto B1140;
      1145: goto B1145;
      1155: goto B1155;
      1156: goto B1156;
      1165: goto B1165;
    else D.Trap('invalid continuation') end;
  B1098:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1107;
    D.Invoke(D.Target(1),1);
    Exit;
  B1107:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 47);
    if v5=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1135); goto B1135 end;
  B1135:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1110); goto B1110 end;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(1156); goto B1156 end else begin D.Step(1155); goto B1155 end;
  B1155:
    D.ReturnFrame();
    Exit;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+117;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1165;
    D.Invoke(D.Target(1),2);
    Exit;
  B1165:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1166, B1186, B1188, B1190, B1195, B1201, B1204, B1231, B1235, B1238, B1244, B1256, B1262, B1274, B1280, B1286, B1288, B1300, B1306, B1308, B1318, B1327, B1335, B1343, B1353, B1362;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1166: goto B1166;
      1186: goto B1186;
      1188: goto B1188;
      1190: goto B1190;
      1195: goto B1195;
      1201: goto B1201;
      1204: goto B1204;
      1231: goto B1231;
      1235: goto B1235;
      1238: goto B1238;
      1244: goto B1244;
      1256: goto B1256;
      1262: goto B1262;
      1274: goto B1274;
      1280: goto B1280;
      1286: goto B1286;
      1288: goto B1288;
      1300: goto B1300;
      1306: goto B1306;
      1308: goto B1308;
      1318: goto B1318;
      1327: goto B1327;
      1335: goto B1335;
      1343: goto B1343;
      1353: goto B1353;
      1362: goto B1362;
    else D.Trap('invalid continuation') end;
  B1166:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(8),4);
    D.Words[D.Global(3)] := v2;
    v3 := D.Pool()+118;
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    PC := 1186;
    D.Invoke(D.Target(7),4);
    Exit;
  B1186:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1188); goto B1188 end;
  B1188:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1201); goto B1201 end end else begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := v4 and not (32);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := Ord(v12 < 65);
    if v13<>0 then begin D.ResultWord(1); begin D.Step(1235); goto B1235 end end else begin D.Step(1231); goto B1231 end;
  B1231:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 90);
    D.ResultWord(v2);
    begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(1190); goto B1190 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1274); goto B1274 end else begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(1190); goto B1190 end;
  B1274:
    D.Words[D.Check(D.Frame^+7)] := 97;
    D.Words[D.Check(D.Frame^+9)] := 122;
    begin D.Step(1280); goto B1280 end;
  B1280:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(45);
    D.ResultWord(v1);
    PC := 1286;
    D.Invoke(D.Target(7),3);
    Exit;
  B1286:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1300); goto B1300 end else begin D.Step(1288); goto B1288 end;
  B1288:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (97));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(1318); goto B1318 end;
  B1300:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(43);
    D.ResultWord(v1);
    PC := 1306;
    D.Invoke(D.Target(7),3);
    Exit;
  B1306:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1308); goto B1308 end;
  B1308:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (97));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1280); goto B1280 end else begin D.Step(1327); goto B1327 end;
  B1327:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 65;
    D.Words[D.Check(D.Frame^+9)] := 90;
    begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (65));
    v3 := D.Words[D.Global(3)];
    v4 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v3) shr (v2 and 31)));
    if v4=0 then begin D.Step(1353); goto B1353 end else begin D.Step(1343); goto B1343 end;
  B1343:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1353); goto B1353 end;
  B1353:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1335); goto B1335 end else begin D.Step(1362); goto B1362 end;
  B1362:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1370, B1381, B1391, B1402, B1412, B1423, B1434, B1445, B1456, B1467, B1478;
  var v1, v2: LongInt;
  begin
    case PC of
      1370: goto B1370;
      1381: goto B1381;
      1391: goto B1391;
      1402: goto B1402;
      1412: goto B1412;
      1423: goto B1423;
      1434: goto B1434;
      1445: goto B1445;
      1456: goto B1456;
      1467: goto B1467;
      1478: goto B1478;
    else D.Trap('invalid continuation') end;
  B1370:
    v1 := D.Pool()+120;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(58);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1381;
    D.Invoke(D.Target(3),12);
    Exit;
  B1381:
    v1 := D.Pool()+135;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1391;
    D.Invoke(D.Target(3),12);
    Exit;
  B1391:
    v1 := D.Pool()+138;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1402;
    D.Invoke(D.Target(3),12);
    Exit;
  B1402:
    v1 := D.Pool()+146;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1412;
    D.Invoke(D.Target(3),12);
    Exit;
  B1412:
    v1 := D.Pool()+148;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(48);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1423;
    D.Invoke(D.Target(3),12);
    Exit;
  B1423:
    v1 := D.Pool()+161;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1434;
    D.Invoke(D.Target(3),12);
    Exit;
  B1434:
    v1 := D.Pool()+168;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1445;
    D.Invoke(D.Target(3),12);
    Exit;
  B1445:
    v1 := D.Pool()+177;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(35);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1456;
    D.Invoke(D.Target(3),12);
    Exit;
  B1456:
    v1 := D.Pool()+186;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1467;
    D.Invoke(D.Target(3),12);
    Exit;
  B1467:
    v1 := D.Pool()+197;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1478;
    D.Invoke(D.Target(3),12);
    Exit;
  B1478:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1479, B1516, B1518, B1519, B1522, B1542, B1552, B1562, B1586, B1597, B1600, B1602, B1611, B1613, B1622, B1632, B1641, B1651, B1660, B1670, B1679, B1689, B1698, B1708, B1717, B1727, B1741, B1743, B1744, B1757, B1779, B1783, B1795, B1799, B1800, B1805, B1806, B1818, B1821, B1824, B1829, B1830;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1479: goto B1479;
      1516: goto B1516;
      1518: goto B1518;
      1519: goto B1519;
      1522: goto B1522;
      1542: goto B1542;
      1552: goto B1552;
      1562: goto B1562;
      1586: goto B1586;
      1597: goto B1597;
      1600: goto B1600;
      1602: goto B1602;
      1611: goto B1611;
      1613: goto B1613;
      1622: goto B1622;
      1632: goto B1632;
      1641: goto B1641;
      1651: goto B1651;
      1660: goto B1660;
      1670: goto B1670;
      1679: goto B1679;
      1689: goto B1689;
      1698: goto B1698;
      1708: goto B1708;
      1717: goto B1717;
      1727: goto B1727;
      1741: goto B1741;
      1743: goto B1743;
      1744: goto B1744;
      1757: goto B1757;
      1779: goto B1779;
      1783: goto B1783;
      1795: goto B1795;
      1799: goto B1799;
      1800: goto B1800;
      1805: goto B1805;
      1806: goto B1806;
      1818: goto B1818;
      1821: goto B1821;
      1824: goto B1824;
      1829: goto B1829;
      1830: goto B1830;
    else D.Trap('invalid continuation') end;
  B1479:
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(20)] := v1;
    D.Words[D.Global(21)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(22)] := v2;
    D.Words[D.Global(23)] := 2147483520;
    v3 := -(1);
    D.Words[D.Global(24)] := v3;
    D.Words[D.Global(25)] := 2147483520;
    v4 := -(1);
    D.Words[D.Global(26)] := v4;
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 1516;
    D.Invoke(D.Target(7),3);
    Exit;
  B1516:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1522); goto B1522 end else begin D.Step(1518); goto B1518 end;
  B1518:
    PC := 1519;
    D.Enter(13,D.Frame^);
    Exit;
  B1519:
    D.Finished^ := True;
    Exit;
  B1522:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(15)] := 0;
    v1 := D.Pool()+205;
    v2 := D.Global(19);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 1542;
    D.Invoke(D.Target(7),4);
    Exit;
  B1542:
    v1 := D.Argument();
    v2 := D.Pool()+207;
    v3 := D.Global(21);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 1552;
    D.Invoke(D.Target(7),4);
    Exit;
  B1552:
    v1 := D.Argument();
    v2 := D.Pool()+209;
    v3 := D.Global(23);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(v3);
    PC := 1562;
    D.Invoke(D.Target(7),4);
    Exit;
  B1562:
    v1 := D.Argument();
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(23)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Global(19)];
    v6 := D.Words[D.Global(20)];
    v7 := D.Words[D.Global(21)];
    v8 := D.Words[D.Global(22)];
    v9 := D.Token(0,4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1586;
    D.Invoke(D.Target(13),3);
    Exit;
  B1586:
    D.Release(2);
    v1 := D.Pool()+211;
    v2 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    PC := 1597;
    D.Invoke(D.Target(7),5);
    Exit;
  B1597:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1602); goto B1602 end else begin D.Step(1600); goto B1600 end;
  B1600:
    D.Words[D.Global(8)] := 8;
    begin D.Step(1602); goto B1602 end;
  B1602:
    v1 := D.Pool()+214;
    v2 := D.Global(25);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 1611;
    D.Invoke(D.Target(7),4);
    Exit;
  B1611:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1743); goto B1743 end else begin D.Step(1613); goto B1613 end;
  B1613:
    v1 := D.Pool()+216;
    v2 := D.Words[D.Global(25)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1632); goto B1632 end else begin D.Step(1622); goto B1622 end;
  B1622:
    D.Words[D.ExternalAddress(D.Target(12),13)] := 0;
    D.Words[D.ExternalAddress(D.Target(12),14)] := 0;
    begin D.Step(1743); goto B1743 end;
  B1632:
    v1 := D.Pool()+217;
    v2 := D.Words[D.Global(25)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1651); goto B1651 end else begin D.Step(1641); goto B1641 end;
  B1641:
    D.Words[D.ExternalAddress(D.Target(12),13)] := 1;
    D.Words[D.ExternalAddress(D.Target(12),14)] := 0;
    begin D.Step(1743); goto B1743 end;
  B1651:
    v1 := D.Pool()+218;
    v2 := D.Words[D.Global(25)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1670); goto B1670 end else begin D.Step(1660); goto B1660 end;
  B1660:
    D.Words[D.ExternalAddress(D.Target(12),13)] := 2;
    D.Words[D.ExternalAddress(D.Target(12),14)] := 0;
    begin D.Step(1743); goto B1743 end;
  B1670:
    v1 := D.Pool()+219;
    v2 := D.Words[D.Global(25)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1689); goto B1689 end else begin D.Step(1679); goto B1679 end;
  B1679:
    D.Words[D.ExternalAddress(D.Target(12),13)] := 2;
    D.Words[D.ExternalAddress(D.Target(12),14)] := 1;
    begin D.Step(1743); goto B1743 end;
  B1689:
    v1 := D.Pool()+221;
    v2 := D.Words[D.Global(25)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1708); goto B1708 end else begin D.Step(1698); goto B1698 end;
  B1698:
    D.Words[D.ExternalAddress(D.Target(12),13)] := 3;
    D.Words[D.ExternalAddress(D.Target(12),14)] := 0;
    begin D.Step(1743); goto B1743 end;
  B1708:
    v1 := D.Pool()+222;
    v2 := D.Words[D.Global(25)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1717); goto B1717 end;
  B1717:
    D.Words[D.ExternalAddress(D.Target(12),13)] := 3;
    D.Words[D.ExternalAddress(D.Target(12),14)] := 1;
    begin D.Step(1743); goto B1743 end;
  B1727:
    v1 := D.Pool()+224;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(25)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(38);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1741;
    D.Invoke(D.Target(2),5);
    Exit;
  B1741:
    D.Release(1);
    begin D.Step(1743); goto B1743 end;
  B1743:
    PC := 1744;
    D.Enter(12,D.Frame^);
    Exit;
  B1744:
    D.Words[D.Global(27)] := 0;
    v1 := D.ExternalWord(D.Target(7),3);
    D.Words[D.Global(28)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1818); goto B1818 end else begin D.Step(1757); goto B1757 end;
  B1757:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(7),2);
    v3 := D.Words[D.Global(27)];
    v4 := D.ExternalWord(D.Target(7),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Int64(v3) + (v3));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1779;
    D.Invoke(D.Target(1),3);
    Exit;
  B1779:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1783;
    D.Enter(11,D.Frame^);
    Exit;
  B1783:
    v1 := D.Global(5);
    v2 := D.Words[D.Global(2)];
    v3 := D.Token(0,4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 1795;
    D.Invoke(D.Target(13),1);
    Exit;
  B1795:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1806); goto B1806 end else begin D.Step(1799); goto B1799 end;
  B1799:
    PC := 1800;
    D.Enter(10,D.Frame^);
    Exit;
  B1800:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 1805;
    D.Invoke(D.Target(13),2);
    Exit;
  B1805:
    PC := 1806;
    D.Enter(1,D.Frame^);
    Exit;
  B1806:
    v1 := D.Words[D.Global(27)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(27)] := v2;
    v3 := D.Words[D.Global(28)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1818); goto B1818 end;
  B1818:
    PC := 1821;
    D.Invoke(D.Target(6),7);
    Exit;
  B1821:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1830); goto B1830 end else begin D.Step(1824); goto B1824 end;
  B1824:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1830); goto B1830 end else begin D.Step(1829); goto B1829 end;
  B1829:
    PC := 1830;
    D.Enter(6,D.Frame^);
    Exit;
  B1830:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    56..327: Routine1;
    328..349: Routine2;
    350..411: Routine3;
    412..430: Routine4;
    431..573: Routine5;
    574..679: Routine6;
    680..740: Routine7;
    741..758: Routine8;
    759..896: Routine9;
    897..1097: Routine10;
    1098..1165: Routine11;
    1166..1362: Routine12;
    1370..1478: Routine13;
    1479..1830: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
