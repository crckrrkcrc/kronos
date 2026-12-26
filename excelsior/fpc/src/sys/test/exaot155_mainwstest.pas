unit ExAot155_mainWStest;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from test/mainWStest.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init155(var Image: TCodeModule);
procedure Run155(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init155(var Image: TCodeModule);
  const DataBytes: array[0..1007] of Byte = (
    109,97,105,110,87,83,116,101,115,116,0,0,37,115,0,0,32,37,115,0,42,0,0,0,32,0,0,0,84,69,83,84,
    32,35,48,58,32,82,101,97,100,32,65,102,116,101,114,32,87,114,105,116,101,32,32,32,32,32,32,0,84,69,83,84,
    32,35,49,58,32,87,114,105,116,101,32,65,108,108,32,97,110,100,32,82,101,97,100,32,32,32,32,0,84,69,83,84,
    32,35,50,58,32,67,114,111,119,108,32,87,114,105,116,101,32,97,110,100,32,82,101,97,100,32,32,0,84,69,83,84,
    32,35,51,58,32,70,97,115,116,32,65,100,100,114,101,115,115,101,115,32,85,112,32,32,32,32,32,0,84,69,83,84,
    32,35,52,58,32,70,97,115,116,32,65,100,100,114,101,115,115,101,115,32,68,111,119,110,32,32,32,0,84,69,83,84,
    32,35,53,58,32,79,118,101,114,108,97,112,32,32,32,84,101,115,116,32,32,32,32,32,32,32,32,0,84,69,83,84,
    32,35,54,58,32,65,100,100,114,101,115,115,101,115,32,84,101,115,116,32,32,32,32,32,32,32,32,0,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,49,48,57,56,55,54,53,52,51,50,49,48,57,56,
    55,54,53,52,51,50,49,48,57,56,55,54,53,52,51,50,49,48,45,43,0,0,0,0,32,47,32,32,0,0,0,0,
    82,69,65,68,32,32,32,32,32,58,32,32,0,0,0,0,32,32,0,0,87,82,73,84,69,32,32,32,32,58,32,32,
    0,0,0,0,32,32,0,0,67,72,65,78,71,69,83,32,32,58,32,32,32,32,32,32,32,32,32,32,32,32,0,0,
    84,69,83,84,32,35,32,48,0,0,0,0,84,69,83,84,32,35,32,49,0,0,0,0,84,69,83,84,32,35,32,50,
    0,0,0,0,84,69,83,84,32,35,54,32,32,97,102,116,101,114,32,105,110,118,101,114,116,32,99,111,110,116,101,110,
    99,101,32,97,116,32,0,0,32,32,0,0,32,88,79,82,32,0,0,0,32,32,0,0,32,88,79,82,32,0,0,0,
    84,69,83,84,32,35,51,0,84,69,83,84,32,35,52,0,84,69,83,84,32,35,53,32,32,97,102,116,101,114,32,105,
    110,118,101,114,116,32,99,111,110,116,101,110,99,101,32,97,116,32,0,0,46,46,0,0,91,0,0,0,93,32,32,32,
    32,32,32,32,0,0,0,0,46,46,0,0,32,32,0,0,32,32,69,82,82,79,82,83,58,32,0,0,32,32,0,0,
    67,97,110,96,116,32,98,101,32,114,117,110,110,101,100,32,117,110,100,101,114,32,69,120,99,101,108,115,105,111,114,32,
    79,83,92,110,92,110,77,97,121,32,98,101,32,98,111,111,116,115,116,114,97,112,112,101,100,32,111,110,108,121,33,92,
    110,92,110,82,101,98,111,111,116,32,97,110,100,32,98,111,111,116,115,116,114,97,112,32,34,109,101,109,87,83,116,101,
    115,116,46,98,111,111,116,34,0,0,0,0,75,82,79,78,79,83,45,50,46,54,32,32,77,65,73,78,32,83,89,83,
    84,69,77,32,84,69,83,84,32,32,32,40,99,41,32,75,82,79,78,79,83,46,32,72,97,99,107,101,100,32,98,121,
    32,76,101,111,112,111,108,100,32,49,55,45,65,117,103,45,57,49,0,0,75,82,79,78,79,83,45,50,46,54,87,83,
    32,91,37,100,93,46,92,110,92,110,37,100,32,100,114,121,115,116,111,110,101,115,47,115,101,99,111,110,100,46,92,110,
    92,110,67,108,111,99,107,32,61,32,37,100,47,37,100,32,110,97,110,111,115,101,99,46,92,110,92,110,77,69,77,79,
    82,89,61,37,100,32,75,66,0,0,0,0,65,82,67,32,98,117,102,102,101,114,0,0,109,97,105,110,32,109,101,109,
    111,114,121,0,101,6,0,0,124,0,0,0,140,0,0,0,199,0,0,0,244,0,0,0,27,1,0,0,55,1,0,0,
    83,1,0,0,166,1,0,0,229,1,0,0,34,2,0,0,68,2,0,0,83,2,0,0,92,2,0,0,110,2,0,0,
    152,2,0,0,194,2,0,0,226,2,0,0,42,3,0,0,57,3,0,0,72,3,0,0,87,3,0,0,169,3,0,0,
    63,4,0,0,78,4,0,0,93,4,0,0,192,4,0,0,63,5,0,0,121,5,0,0,11,6,0,0,38,6,0,0,
    9,0,0,0,20,0,0,0,4,0,0,0,56,0,0,0);

  begin with Image do begin
    Name := 'mainWStest'; Path := Name+'.pas';
    Pool := 217; Procs := 31; Code := Procs;
    Multi := 2; Extra := 76;
    Globals := 24; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 156;
    Imports[1].Target := 153;
    Imports[2].Target := 55;
    Imports[3].Target := 151;
  end end;

procedure Run155(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B124, B136;
  var v1, v2: LongInt;
  begin
    case PC of
      124: goto B124;
      136: goto B136;
    else D.Trap('invalid continuation') end;
  B124:
    v1 := D.Mask^;
    v2 := v1 and not (2);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+3)] := v1;
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 136;
    D.Invoke(D.Target(1),4);
    Exit;
  B136:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B140, B156, B168, B176, B183, B186, B187, B193, B195;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      140: goto B140;
      156: goto B156;
      168: goto B168;
      176: goto B176;
      183: goto B183;
      186: goto B186;
      187: goto B187;
      193: goto B193;
      195: goto B195;
    else D.Trap('invalid continuation') end;
  B140:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Mask^;
    v4 := v3 and not (2);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+3)] := v3;
    v5 := D.Words[D.Global(2)];
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 156;
    D.Invoke(D.Target(1),4);
    Exit;
  B156:
    v1 := D.Pool()+3;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 168;
    D.Invoke(D.Target(1),5);
    Exit;
  B168:
    D.Release(1);
    v1 := D.Global(2);
    Inc(D.Words[D.Check(v1)],1);
    PC := 176;
    D.Invoke(D.Target(1),3);
    Exit;
  B176:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 183;
    D.Invoke(D.Target(1),4);
    Exit;
  B183:
    PC := 186;
    D.Invoke(D.Target(1),3);
    Exit;
  B186:
    PC := 187;
    D.Enter(1,D.Frame^);
    Exit;
  B187:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 > 34);
    if v2=0 then begin D.Step(195); goto B195 end else begin D.Step(193); goto B193 end;
  B193:
    D.Words[D.Global(2)] := 9;
    begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B199, B222, B227, B230, B239, B240;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      199: goto B199;
      222: goto B222;
      227: goto B227;
      230: goto B230;
      239: goto B239;
      240: goto B240;
    else D.Trap('invalid continuation') end;
  B199:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    v3 := v2 and not (2);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+3)] := v2;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := Ord(v4 <= v8);
    if v9=0 then begin D.Step(239); goto B239 end else begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 227;
    D.Invoke(D.Target(1),4);
    Exit;
  B227:
    PC := 230;
    D.Invoke(D.Target(1),3);
    Exit;
  B230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(222); goto B222 end else begin D.Step(239); goto B239 end;
  B239:
    PC := 240;
    D.Enter(1,D.Frame^);
    Exit;
  B240:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B244, B261, B273, B278, B279;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      244: goto B244;
      261: goto B261;
      273: goto B273;
      278: goto B278;
      279: goto B279;
    else D.Trap('invalid continuation') end;
  B244:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Mask^;
    v5 := v4 and not (2);
    D.Mask^ := v5;
    D.Words[D.Check(D.Frame^+3)] := v4;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 261;
    D.Invoke(D.Target(1),4);
    Exit;
  B261:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 273;
    D.Invoke(D.Target(1),5);
    Exit;
  B273:
    D.Release(1);
    PC := 278;
    D.Invoke(D.Target(1),3);
    Exit;
  B278:
    PC := 279;
    D.Enter(1,D.Frame^);
    Exit;
  B279:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B283, B296, B306, B307;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      283: goto B283;
      296: goto B296;
      306: goto B306;
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B283:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Mask^;
    v3 := v2 and not (2);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 296;
    D.Invoke(D.Target(1),4);
    Exit;
  B296:
    v1 := D.Pool()+5;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 306;
    D.Invoke(D.Target(1),5);
    Exit;
  B306:
    PC := 307;
    D.Enter(1,D.Frame^);
    Exit;
  B307:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B311, B324, B334, B335;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      311: goto B311;
      324: goto B324;
      334: goto B334;
      335: goto B335;
    else D.Trap('invalid continuation') end;
  B311:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Mask^;
    v3 := v2 and not (2);
    D.Mask^ := v3;
    D.Words[D.Check(D.Frame^+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 324;
    D.Invoke(D.Target(1),4);
    Exit;
  B324:
    v1 := D.Pool()+6;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 334;
    D.Invoke(D.Target(1),5);
    Exit;
  B334:
    PC := 335;
    D.Enter(1,D.Frame^);
    Exit;
  B335:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B339, B399, B412, B421;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      339: goto B339;
      399: goto B399;
      412: goto B412;
      421: goto B421;
    else D.Trap('invalid continuation') end;
  B339:
    D.Reserve(2);
    v1 := D.Words[D.Global(4)];
    v2 := D.Pool()+7;
    D.ForwardWords(v1,v2,8);
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Pool()+15;
    D.ForwardWords(v4,v5,8);
    v6 := D.Words[D.Global(4)];
    v7 := D.Check(Int64(v6)+16);
    v8 := D.Pool()+23;
    D.ForwardWords(v7,v8,8);
    v9 := D.Words[D.Global(4)];
    v10 := D.Check(Int64(v9)+24);
    v11 := D.Pool()+31;
    D.ForwardWords(v10,v11,8);
    v12 := D.Words[D.Global(4)];
    v13 := D.Check(Int64(v12)+32);
    v14 := D.Pool()+39;
    D.ForwardWords(v13,v14,8);
    v15 := D.Words[D.Global(4)];
    v16 := D.Check(Int64(v15)+40);
    v17 := D.Pool()+47;
    D.ForwardWords(v16,v17,8);
    v18 := D.Words[D.Global(4)];
    v19 := D.Check(Int64(v18)+48);
    v20 := D.Pool()+55;
    D.ForwardWords(v19,v20,8);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 6;
    begin D.Step(399); goto B399 end;
  B399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 412;
    D.Enter(4,D.Frame^);
    Exit;
  B412:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(399); goto B399 end else begin D.Step(421); goto B421 end;
  B421:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B422, B430, B435, B446, B455, B466, B481, B484;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      422: goto B422;
      430: goto B430;
      435: goto B435;
      446: goto B446;
      455: goto B455;
      466: goto B466;
      481: goto B481;
      484: goto B484;
    else D.Trap('invalid continuation') end;
  B422:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 31;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(446); goto B446 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v5);
    begin D.Step(455); goto B455 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v5);
    begin D.Step(455); goto B455 end;
  B455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(430); goto B430 end else begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^-2)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 32);
    if v6=0 then begin D.Step(484); goto B484 end else begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(484); goto B484 end;
  B484:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B485, B492, B505, B517, B527, B538;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      485: goto B485;
      492: goto B492;
      505: goto B505;
      517: goto B517;
      527: goto B527;
      538: goto B538;
    else D.Trap('invalid continuation') end;
  B485:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 7;
    begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := Ord(v3 >= 10);
    if v4=0 then begin D.Step(517); goto B517 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(55) + (v5));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v6);
    begin D.Step(527); goto B527 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(48) + (v5));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v6);
    begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(492); goto B492 end else begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B546, B549, B554, B561, B579;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      546: goto B546;
      549: goto B549;
      554: goto B554;
      561: goto B561;
      579: goto B579;
    else D.Trap('invalid continuation') end;
  B546:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(579); goto B579 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(579); goto B579 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(549); goto B549 end;
  B579:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B580, B587;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      580: goto B580;
      587: goto B587;
    else D.Trap('invalid continuation') end;
  B580:
    D.SaveValues();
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
    PC := 587;
    D.Enter(10,D.Frame^);
    Exit;
  B587:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B595, B601, B603;
  var v1: LongInt;
  begin
    case PC of
      595: goto B595;
      601: goto B601;
      603: goto B603;
    else D.Trap('invalid continuation') end;
  B595:
    v1 := D.Pool()+63;
    D.ResultWord(v1);
    D.ResultWord(56);
    PC := 601;
    D.Enter(2,D.Frame^);
    Exit;
  B601:
    D.ResultWord(5);
    PC := 603;
    D.Enter(3,D.Frame^);
    Exit;
  B603:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B604, B613, B621;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      604: goto B604;
      613: goto B613;
      621: goto B621;
    else D.Trap('invalid continuation') end;
  B604:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 613;
    D.Enter(9,D.Frame^);
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+78;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 621;
    D.Enter(11,D.Frame^);
    Exit;
  B621:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B622, B634, B639, B647, B661;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      622: goto B622;
      634: goto B634;
      639: goto B639;
      647: goto B647;
      661: goto B661;
    else D.Trap('invalid continuation') end;
  B622:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Pool()+80;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 634;
    D.Enter(11,D.Frame^);
    Exit;
  B634:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 639;
    D.Enter(9,D.Frame^);
    Exit;
  B639:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+84;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 647;
    D.Enter(11,D.Frame^);
    Exit;
  B647:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(48);
    D.ResultWord(49);
    D.ResultWord(v5);
    PC := 661;
    D.Enter(8,D.Frame^);
    Exit;
  B661:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B664, B676, B681, B689, B703;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      664: goto B664;
      676: goto B676;
      681: goto B681;
      689: goto B689;
      703: goto B703;
    else D.Trap('invalid continuation') end;
  B664:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Pool()+85;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 676;
    D.Enter(11,D.Frame^);
    Exit;
  B676:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 681;
    D.Enter(9,D.Frame^);
    Exit;
  B681:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Pool()+89;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 689;
    D.Enter(11,D.Frame^);
    Exit;
  B689:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(48);
    D.ResultWord(49);
    D.ResultWord(v5);
    PC := 703;
    D.Enter(8,D.Frame^);
    Exit;
  B703:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B706, B719, B735;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      706: goto B706;
      719: goto B719;
      735: goto B735;
    else D.Trap('invalid continuation') end;
  B706:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+90;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(22);
    PC := 719;
    D.Enter(11,D.Frame^);
    Exit;
  B719:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v5 xor (v6);
    D.ResultWord(v4);
    D.ResultWord(32);
    D.ResultWord(42);
    D.ResultWord(v7);
    PC := 735;
    D.Enter(8,D.Frame^);
    Exit;
  B735:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B738, B752, B760, B764, B773, B777, B786, B790, B801, B805, B808;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      738: goto B738;
      752: goto B752;
      760: goto B760;
      764: goto B764;
      773: goto B773;
      777: goto B777;
      786: goto B786;
      790: goto B790;
      801: goto B801;
      805: goto B805;
      808: goto B808;
    else D.Trap('invalid continuation') end;
  B738:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 752;
    D.Enter(13,D.Frame^);
    Exit;
  B752:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 760;
    D.Enter(11,D.Frame^);
    Exit;
  B760:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 764;
    D.Enter(2,D.Frame^);
    Exit;
  B764:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 773;
    D.Enter(14,D.Frame^);
    Exit;
  B773:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 777;
    D.Enter(2,D.Frame^);
    Exit;
  B777:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 786;
    D.Enter(15,D.Frame^);
    Exit;
  B786:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 790;
    D.Enter(2,D.Frame^);
    Exit;
  B790:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 801;
    D.Enter(16,D.Frame^);
    Exit;
  B801:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 805;
    D.Enter(2,D.Frame^);
    Exit;
  B805:
    D.Words[D.Check(D.Frame^+10)] := 0;
    PC := 808;
    D.Enter(12,D.Frame^);
    Exit;
  B808:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B810, B824;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      810: goto B810;
      824: goto B824;
    else D.Trap('invalid continuation') end;
  B810:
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
    v7 := D.Pool()+96;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(8);
    PC := 824;
    D.Enter(17,D.Frame^);
    Exit;
  B824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B825, B839;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      825: goto B825;
      839: goto B839;
    else D.Trap('invalid continuation') end;
  B825:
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
    v7 := D.Pool()+99;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(8);
    PC := 839;
    D.Enter(17,D.Frame^);
    Exit;
  B839:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B840, B854;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      840: goto B840;
      854: goto B854;
    else D.Trap('invalid continuation') end;
  B840:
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
    v7 := D.Pool()+102;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(8);
    PC := 854;
    D.Enter(17,D.Frame^);
    Exit;
  B854:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B855, B869, B880, B887, B891, B900, B904, B913, B917, B928, B932, B935;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      855: goto B855;
      869: goto B869;
      880: goto B880;
      887: goto B887;
      891: goto B891;
      900: goto B900;
      904: goto B904;
      913: goto B913;
      917: goto B917;
      928: goto B928;
      932: goto B932;
      935: goto B935;
    else D.Trap('invalid continuation') end;
  B855:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 869;
    D.Enter(13,D.Frame^);
    Exit;
  B869:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Pool()+105;
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(34);
    PC := 880;
    D.Enter(11,D.Frame^);
    Exit;
  B880:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 887;
    D.Enter(9,D.Frame^);
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 891;
    D.Enter(2,D.Frame^);
    Exit;
  B891:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 900;
    D.Enter(14,D.Frame^);
    Exit;
  B900:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 904;
    D.Enter(2,D.Frame^);
    Exit;
  B904:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 913;
    D.Enter(15,D.Frame^);
    Exit;
  B913:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 917;
    D.Enter(2,D.Frame^);
    Exit;
  B917:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 928;
    D.Enter(16,D.Frame^);
    Exit;
  B928:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 932;
    D.Enter(2,D.Frame^);
    Exit;
  B932:
    D.Words[D.Check(D.Frame^+9)] := 0;
    PC := 935;
    D.Enter(12,D.Frame^);
    Exit;
  B935:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B937, B955, B963, B967, B980, B990, B999, B1009, B1016, B1020, B1029, B1039, B1046, B1056, B1063, B1067, B1078, B1082, B1085;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      937: goto B937;
      955: goto B955;
      963: goto B963;
      967: goto B967;
      980: goto B980;
      990: goto B990;
      999: goto B999;
      1009: goto B1009;
      1016: goto B1016;
      1020: goto B1020;
      1029: goto B1029;
      1039: goto B1039;
      1046: goto B1046;
      1056: goto B1056;
      1063: goto B1063;
      1067: goto B1067;
      1078: goto B1078;
      1082: goto B1082;
      1085: goto B1085;
    else D.Trap('invalid continuation') end;
  B937:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Check(D.Frame^+10);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v5);
    D.ResultWord(127);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 955;
    D.Enter(13,D.Frame^);
    Exit;
  B955:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 963;
    D.Enter(11,D.Frame^);
    Exit;
  B963:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 967;
    D.Enter(2,D.Frame^);
    Exit;
  B967:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 xor (v2);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Check(D.Frame^+10);
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(127);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 980;
    D.Enter(14,D.Frame^);
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Pool()+114;
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 990;
    D.Enter(11,D.Frame^);
    Exit;
  B990:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := v3 xor (v4);
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 999;
    D.Enter(9,D.Frame^);
    Exit;
  B999:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Pool()+115;
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 1009;
    D.Enter(11,D.Frame^);
    Exit;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1016;
    D.Enter(9,D.Frame^);
    Exit;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1020;
    D.Enter(2,D.Frame^);
    Exit;
  B1020:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1029;
    D.Enter(15,D.Frame^);
    Exit;
  B1029:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Pool()+117;
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1039;
    D.Enter(11,D.Frame^);
    Exit;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1046;
    D.Enter(9,D.Frame^);
    Exit;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Pool()+118;
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 1056;
    D.Enter(11,D.Frame^);
    Exit;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1063;
    D.Enter(9,D.Frame^);
    Exit;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1067;
    D.Enter(2,D.Frame^);
    Exit;
  B1067:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1078;
    D.Enter(16,D.Frame^);
    Exit;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1082;
    D.Enter(2,D.Frame^);
    Exit;
  B1082:
    D.Words[D.Check(D.Frame^+10)] := 0;
    PC := 1085;
    D.Enter(12,D.Frame^);
    Exit;
  B1085:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1087, B1101;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1087: goto B1087;
      1101: goto B1101;
    else D.Trap('invalid continuation') end;
  B1087:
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
    v7 := D.Pool()+120;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(7);
    PC := 1101;
    D.Enter(22,D.Frame^);
    Exit;
  B1101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1102, B1116;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1102: goto B1102;
      1116: goto B1116;
    else D.Trap('invalid continuation') end;
  B1102:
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
    v7 := D.Pool()+122;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(7);
    PC := 1116;
    D.Enter(22,D.Frame^);
    Exit;
  B1116:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1117, B1131, B1142, B1149, B1159, B1166, B1170, B1179, B1183, B1192, B1196, B1207, B1211, B1214;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1117: goto B1117;
      1131: goto B1131;
      1142: goto B1142;
      1149: goto B1149;
      1159: goto B1159;
      1166: goto B1166;
      1170: goto B1170;
      1179: goto B1179;
      1183: goto B1183;
      1192: goto B1192;
      1196: goto B1196;
      1207: goto B1207;
      1211: goto B1211;
      1214: goto B1214;
    else D.Trap('invalid continuation') end;
  B1117:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1131;
    D.Enter(13,D.Frame^);
    Exit;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Pool()+124;
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(34);
    PC := 1142;
    D.Enter(11,D.Frame^);
    Exit;
  B1142:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1149;
    D.Enter(9,D.Frame^);
    Exit;
  B1149:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1159;
    D.Enter(11,D.Frame^);
    Exit;
  B1159:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1166;
    D.Enter(9,D.Frame^);
    Exit;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1170;
    D.Enter(2,D.Frame^);
    Exit;
  B1170:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1179;
    D.Enter(14,D.Frame^);
    Exit;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1183;
    D.Enter(2,D.Frame^);
    Exit;
  B1183:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1192;
    D.Enter(15,D.Frame^);
    Exit;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1196;
    D.Enter(2,D.Frame^);
    Exit;
  B1196:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1207;
    D.Enter(16,D.Frame^);
    Exit;
  B1207:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1211;
    D.Enter(2,D.Frame^);
    Exit;
  B1211:
    D.Words[D.Check(D.Frame^+10)] := 0;
    PC := 1214;
    D.Enter(12,D.Frame^);
    Exit;
  B1214:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1216, B1224, B1225, B1236, B1238, B1247, B1249, B1251, B1260, B1262, B1264, B1273, B1275, B1277, B1287, B1289, B1291, B1302, B1304, B1306, B1315, B1317, B1320, B1322, B1331, B1333, B1342;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1216: goto B1216;
      1224: goto B1224;
      1225: goto B1225;
      1236: goto B1236;
      1238: goto B1238;
      1247: goto B1247;
      1249: goto B1249;
      1251: goto B1251;
      1260: goto B1260;
      1262: goto B1262;
      1264: goto B1264;
      1273: goto B1273;
      1275: goto B1275;
      1277: goto B1277;
      1287: goto B1287;
      1289: goto B1289;
      1291: goto B1291;
      1302: goto B1302;
      1304: goto B1304;
      1306: goto B1306;
      1315: goto B1315;
      1317: goto B1317;
      1320: goto B1320;
      1322: goto B1322;
      1331: goto B1331;
      1333: goto B1333;
      1342: goto B1342;
    else D.Trap('invalid continuation') end;
  B1216:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1224); goto B1224 end;
  B1224:
    D.ReturnFrame();
    Exit;
  B1225:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1342); goto B1342 end else begin D.Step(1236); goto B1236 end;
  B1236:
    D.ResultWord(2);
    PC := 1238;
    D.Enter(5,D.Frame^);
    Exit;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Token(0,18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1247;
    D.Invoke(D.Target(4),1);
    Exit;
  B1247:
    D.ResultWord(2);
    PC := 1249;
    D.Enter(6,D.Frame^);
    Exit;
  B1249:
    D.ResultWord(3);
    PC := 1251;
    D.Enter(5,D.Frame^);
    Exit;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Token(0,19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1260;
    D.Invoke(D.Target(4),2);
    Exit;
  B1260:
    D.ResultWord(3);
    PC := 1262;
    D.Enter(6,D.Frame^);
    Exit;
  B1262:
    D.ResultWord(4);
    PC := 1264;
    D.Enter(5,D.Frame^);
    Exit;
  B1264:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Token(0,20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1273;
    D.Invoke(D.Target(4),5);
    Exit;
  B1273:
    D.ResultWord(4);
    PC := 1275;
    D.Enter(6,D.Frame^);
    Exit;
  B1275:
    D.ResultWord(5);
    PC := 1277;
    D.Enter(5,D.Frame^);
    Exit;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Token(0,23);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 1287;
    D.Invoke(D.Target(4),3);
    Exit;
  B1287:
    D.ResultWord(5);
    PC := 1289;
    D.Enter(6,D.Frame^);
    Exit;
  B1289:
    D.ResultWord(6);
    PC := 1291;
    D.Enter(5,D.Frame^);
    Exit;
  B1291:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := -(1);
    v5 := D.Token(0,24);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1302;
    D.Invoke(D.Target(4),3);
    Exit;
  B1302:
    D.ResultWord(6);
    PC := 1304;
    D.Enter(6,D.Frame^);
    Exit;
  B1304:
    D.ResultWord(7);
    PC := 1306;
    D.Enter(5,D.Frame^);
    Exit;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Token(0,25);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1315;
    D.Invoke(D.Target(4),6);
    Exit;
  B1315:
    D.ResultWord(7);
    PC := 1317;
    D.Enter(6,D.Frame^);
    Exit;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1333); goto B1333 end else begin D.Step(1320); goto B1320 end;
  B1320:
    D.ResultWord(8);
    PC := 1322;
    D.Enter(5,D.Frame^);
    Exit;
  B1322:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Token(0,21);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1331;
    D.Invoke(D.Target(4),4);
    Exit;
  B1331:
    D.ResultWord(8);
    PC := 1333;
    D.Enter(6,D.Frame^);
    Exit;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1342); goto B1342 end;
  B1342:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1343, B1356, B1357, B1367, B1377, B1385, B1395, B1400;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1343: goto B1343;
      1356: goto B1356;
      1357: goto B1357;
      1367: goto B1367;
      1377: goto B1377;
      1385: goto B1385;
      1395: goto B1395;
      1400: goto B1400;
    else D.Trap('invalid continuation') end;
  B1343:
    D.Reserve(2);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := v2 and (63);
    if v3=0 then begin D.Step(1357); goto B1357 end else begin D.Step(1356); goto B1356 end;
  B1356:
    D.ReturnFrame();
    Exit;
  B1357:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.ExternalWord(D.Target(4),2);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1367;
    D.Enter(9,D.Frame^);
    Exit;
  B1367:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 1377;
    D.Enter(10,D.Frame^);
    Exit;
  B1377:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1385;
    D.Enter(9,D.Frame^);
    Exit;
  B1385:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(15);
    PC := 1395;
    D.Enter(10,D.Frame^);
    Exit;
  B1395:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1400;
    D.Enter(4,D.Frame^);
    Exit;
  B1400:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1401, B1425, B1432, B1442, B1449, B1459, B1466, B1476, B1485, B1495, B1504, B1514, B1522, B1527, B1538, B1543, B1546;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1401: goto B1401;
      1425: goto B1425;
      1432: goto B1432;
      1442: goto B1442;
      1449: goto B1449;
      1459: goto B1459;
      1466: goto B1466;
      1476: goto B1476;
      1485: goto B1485;
      1495: goto B1495;
      1504: goto B1504;
      1514: goto B1514;
      1522: goto B1522;
      1527: goto B1527;
      1538: goto B1538;
      1543: goto B1543;
      1546: goto B1546;
    else D.Trap('invalid continuation') end;
  B1401:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Mask^;
    v5 := v4 and not (2);
    D.Mask^ := v5;
    D.Words[D.Check(D.Frame^+3)] := v4;
    D.Words[D.Global(10)] := 0;
    v6 := D.Words[D.Global(9)];
    v7 := D.Global(10);
    v8 := D.Pool()+134;
    D.ResultWord(v6);
    D.ResultWord(79);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 1425;
    D.Enter(11,D.Frame^);
    Exit;
  B1425:
    v1 := D.Words[D.Global(9)];
    v2 := D.Global(10);
    v3 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1432;
    D.Enter(9,D.Frame^);
    Exit;
  B1432:
    v1 := D.Words[D.Global(9)];
    v2 := D.Global(10);
    v3 := D.Pool()+135;
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 1442;
    D.Enter(11,D.Frame^);
    Exit;
  B1442:
    v1 := D.Words[D.Global(9)];
    v2 := D.Global(10);
    v3 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1449;
    D.Enter(9,D.Frame^);
    Exit;
  B1449:
    v1 := D.Words[D.Global(9)];
    v2 := D.Global(10);
    v3 := D.Pool()+138;
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1459;
    D.Enter(11,D.Frame^);
    Exit;
  B1459:
    v1 := D.Words[D.Global(9)];
    v2 := D.Global(10);
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1466;
    D.Enter(9,D.Frame^);
    Exit;
  B1466:
    v1 := D.Words[D.Global(9)];
    v2 := D.Global(10);
    v3 := D.Pool()+139;
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1476;
    D.Enter(11,D.Frame^);
    Exit;
  B1476:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Global(11)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Global(10);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1485;
    D.Enter(9,D.Frame^);
    Exit;
  B1485:
    v1 := D.Words[D.Global(9)];
    v2 := D.Global(10);
    v3 := D.Pool()+140;
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(10);
    PC := 1495;
    D.Enter(11,D.Frame^);
    Exit;
  B1495:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Global(10);
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1504;
    D.Enter(9,D.Frame^);
    Exit;
  B1504:
    v1 := D.Words[D.Global(9)];
    v2 := D.Global(10);
    v3 := D.Pool()+143;
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 1514;
    D.Enter(11,D.Frame^);
    Exit;
  B1514:
    v1 := D.Words[D.Global(9)];
    v2 := D.Global(10);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1522;
    D.Enter(11,D.Frame^);
    Exit;
  B1522:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1527;
    D.Enter(4,D.Frame^);
    Exit;
  B1527:
    v1 := D.Words[D.Check(D.Frame^+3)];
    D.Mask^ := v1;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 > 1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1543); goto B1543 end end else begin D.Step(1538); goto B1538 end;
  B1538:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (15);
    v3 := Ord(v2 = 15);
    D.ResultWord(v3);
    begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1546;
    D.Enter(26,D.Frame^);
    Exit;
  B1546:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1547;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1547: goto B1547;
    else D.Trap('invalid continuation') end;
  B1547:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 305419896;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v9 = 305419896);
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1574, B1582, B1592, B1604, B1614;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1574: goto B1574;
      1582: goto B1582;
      1592: goto B1592;
      1604: goto B1604;
      1614: goto B1614;
    else D.Trap('invalid continuation') end;
  B1574:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 131072;
    begin D.Step(1582); goto B1582 end;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 4194304);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1614); goto B1614 end else begin D.Step(1592); goto B1592 end;
  B1592:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := -(1);
    v6 := Ord(v4 <> v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1614); goto B1614 end else begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],131072);
    begin D.Step(1582); goto B1582 end;
  B1614:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (131071));
    D.ForwardWords(131072,131071,v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1637, B1640, B1645, B1656, B1658, B1660, B1662, B1666, B1672, B1683, B1692, B1698, B1725, B1737, B1751, B1761, B1763, B1766, B1768, B1775, B1777, B1798, B1819, B1824, B1830, B1835;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1637: goto B1637;
      1640: goto B1640;
      1645: goto B1645;
      1656: goto B1656;
      1658: goto B1658;
      1660: goto B1660;
      1662: goto B1662;
      1666: goto B1666;
      1672: goto B1672;
      1683: goto B1683;
      1692: goto B1692;
      1698: goto B1698;
      1725: goto B1725;
      1737: goto B1737;
      1751: goto B1751;
      1761: goto B1761;
      1763: goto B1763;
      1766: goto B1766;
      1768: goto B1768;
      1775: goto B1775;
      1777: goto B1777;
      1798: goto B1798;
      1819: goto B1819;
      1824: goto B1824;
      1830: goto B1830;
      1835: goto B1835;
    else D.Trap('invalid continuation') end;
  B1637:
    D.Words[D.Global(3)] := 0;
    PC := 1640;
    D.Enter(1,D.Frame^);
    Exit;
  B1640:
    v1 := D.Mask^;
    v2 := v1 and (3);
    if v2=0 then begin D.Step(1660); goto B1660 end else begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Pool()+144;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(104);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1656;
    D.Invoke(D.Target(1),5);
    Exit;
  B1656:
    D.Mask^ := 0;
    begin D.Step(1658); goto B1658 end;
  B1658:
    begin D.Step(1658); goto B1658 end;
  B1660:
    PC := 1662;
    D.Enter(30,D.Frame^);
    Exit;
  B1662:
    v1 := D.Argument();
    D.Words[D.Global(13)] := v1;
    PC := 1666;
    D.Invoke(D.Target(1),2);
    Exit;
  B1666:
    D.ResultWord(43);
    D.ResultWord(0);
    PC := 1672;
    D.Invoke(D.Target(1),4);
    Exit;
  B1672:
    v1 := D.Pool()+171;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(70);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1683;
    D.Invoke(D.Target(1),5);
    Exit;
  B1683:
    v1 := D.Global(14);
    v2 := D.Global(15);
    v3 := D.Global(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1692;
    D.Invoke(D.Target(3),1);
    Exit;
  B1692:
    D.ResultWord(35);
    D.ResultWord(0);
    PC := 1698;
    D.Invoke(D.Target(1),4);
    Exit;
  B1698:
    v1 := D.Pool()+189;
    v2 := D.Reserve(0);
    D.Store(2);
    v3 := D.Words[D.Global(14)];
    D.Store(v3);
    v4 := D.Words[D.Global(15)];
    D.Store(v4);
    v5 := D.Words[D.Global(16)];
    D.Store(v5);
    v6 := D.Words[D.Global(13)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := SarLongInt(v7,8 and 31);
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(84);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 1725;
    D.Invoke(D.Target(1),5);
    Exit;
  B1725:
    D.Release(5);
    D.Words[D.Global(2)] := 9;
    D.Words[D.Global(5)] := 1;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(17)] := 0;
    PC := 1737;
    D.Enter(7,D.Frame^);
    Exit;
  B1737:
    v1 := D.Token(0,27);
    D.Words[D.ExternalAddress(D.Target(3),3)] := v1;
    v2 := D.Mask^;
    v3 := v2 or (2);
    D.Mask^ := v3;
    D.Words[D.Global(18)] := 50;
    begin D.Step(1751); goto B1751 end;
  B1751:
    v1 := D.Global(18);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(1261568);
    PC := 1761;
    D.Enter(29,D.Frame^);
    Exit;
  B1761:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1766); goto B1766 end end else begin D.Step(1763); goto B1763 end;
  B1763:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1751); goto B1751 end else begin D.Step(1768); goto B1768 end;
  B1768:
    D.ResultWord(1261568);
    PC := 1775;
    D.Enter(29,D.Frame^);
    Exit;
  B1775:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1798); goto B1798 end else begin D.Step(1777); goto B1777 end;
  B1777:
    D.Words[D.Global(7)] := 1261568;
    v1 := LongInt(Int64(1261568) + (512));
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(8)] := v2;
    v3 := D.Pool()+211;
    D.ResultWord(v3);
    D.ResultWord(10);
    D.ResultWord(1);
    PC := 1798;
    D.Enter(28,D.Frame^);
    Exit;
  B1798:
    D.Words[D.Global(7)] := 393216;
    v1 := LongInt(Int64(393216) + (8192));
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(8)] := v2;
    v3 := D.Pool()+214;
    D.ResultWord(v3);
    D.ResultWord(11);
    D.ResultWord(8);
    PC := 1819;
    D.Enter(28,D.Frame^);
    Exit;
  B1819:
    v1 := D.Words[D.Global(6)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1830); goto B1830 end else begin D.Step(1824); goto B1824 end;
  B1824:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Global(5)] := v2;
    begin D.Step(1835); goto B1835 end;
  B1830:
    v1 := -(1);
    v2 := D.Words[D.Global(5)];
    v3 := v1 xor (v2);
    D.Words[D.Global(5)] := v3;
    begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1768); goto B1768 end;
  end;
begin
  case PC of
    124..136: Routine1;
    140..195: Routine2;
    199..240: Routine3;
    244..279: Routine4;
    283..307: Routine5;
    311..335: Routine6;
    339..421: Routine7;
    422..484: Routine8;
    485..538: Routine9;
    546..579: Routine10;
    580..587: Routine11;
    595..603: Routine12;
    604..621: Routine13;
    622..661: Routine14;
    664..703: Routine15;
    706..735: Routine16;
    738..808: Routine17;
    810..824: Routine18;
    825..839: Routine19;
    840..854: Routine20;
    855..935: Routine21;
    937..1085: Routine22;
    1087..1101: Routine23;
    1102..1116: Routine24;
    1117..1214: Routine25;
    1216..1342: Routine26;
    1343..1400: Routine27;
    1401..1546: Routine28;
    1547..1547: Routine29;
    1574..1614: Routine30;
    1637..1835: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
