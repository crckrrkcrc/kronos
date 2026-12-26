unit ExAot576_cold_fd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from i41/cold_fd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init576(var Image: TCodeModule);
procedure Run576(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init576(var Image: TCodeModule);
  const DataBytes: array[0..1359] of Byte = (
    99,111,108,100,95,102,100,0,48,49,50,51,52,53,54,55,56,57,65,66,67,68,69,70,0,0,0,0,48,49,50,51,
    52,53,54,55,56,57,97,98,99,100,101,102,0,0,0,0,42,42,42,32,112,114,105,110,116,95,101,114,114,111,114,58,
    32,109,111,114,101,32,116,104,101,110,32,50,53,54,32,98,121,116,101,115,32,102,111,114,32,97,114,103,117,109,101,110,
    116,32,42,42,42,0,0,0,83,18,0,0,245,18,0,0,245,18,0,0,59,18,0,0,75,18,0,0,245,18,0,0,
    245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,115,18,0,0,67,18,0,0,245,18,0,0,91,18,0,0,
    99,18,0,0,245,18,0,0,145,18,0,0,145,18,0,0,145,18,0,0,145,18,0,0,145,18,0,0,145,18,0,0,
    145,18,0,0,145,18,0,0,145,18,0,0,145,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,
    245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,
    245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,
    245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,
    245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,
    245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,
    245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,
    245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,
    245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,245,18,0,0,107,18,0,0,118,21,0,0,
    140,21,0,0,91,21,0,0,113,21,0,0,102,21,0,0,124,21,0,0,96,21,0,0,178,21,0,0,178,21,0,0,
    178,21,0,0,178,21,0,0,178,21,0,0,178,21,0,0,129,21,0,0,178,21,0,0,178,21,0,0,178,21,0,0,
    135,21,0,0,178,21,0,0,178,21,0,0,178,21,0,0,178,21,0,0,107,21,0,0,178,21,0,0,178,21,0,0,
    155,21,0,0,67,111,110,115,111,108,32,112,114,111,103,114,97,109,32,102,111,114,32,75,114,111,110,111,115,45,80,50,
    46,54,32,112,114,111,99,101,115,115,111,114,46,92,110,0,105,111,32,32,37,36,56,104,61,37,36,52,104,32,0,0,
    37,36,56,104,61,37,36,56,104,32,0,0,37,99,0,0,37,99,0,0,37,99,0,0,63,0,0,0,92,110,0,0,
    92,110,0,0,92,110,81,117,105,116,92,110,0,0,0,0,37,99,63,0,92,110,0,0,99,24,0,0,226,24,0,0,
    226,24,0,0,127,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,
    226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,
    226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,
    226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,
    226,24,0,0,226,24,0,0,199,24,0,0,155,24,0,0,4,24,0,0,4,24,0,0,4,24,0,0,4,24,0,0,
    4,24,0,0,4,24,0,0,4,24,0,0,4,24,0,0,4,24,0,0,4,24,0,0,226,24,0,0,226,24,0,0,
    226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,33,24,0,0,33,24,0,0,33,24,0,0,
    33,24,0,0,33,24,0,0,33,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,
    226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,214,24,0,0,226,24,0,0,226,24,0,0,
    226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,
    226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,226,24,0,0,64,24,0,0,64,24,0,0,64,24,0,0,
    64,24,0,0,64,24,0,0,64,24,0,0,92,110,75,114,111,110,111,115,45,80,50,46,54,32,99,111,108,100,32,108,
    111,97,100,101,114,46,92,110,0,0,0,0,102,100,32,114,101,97,100,32,101,114,114,111,114,32,37,100,46,92,110,0,
    70,108,111,112,112,121,32,100,105,115,107,32,110,111,116,32,114,101,97,100,121,46,92,110,0,0,0,0,119,100,32,114,
    101,97,100,32,101,114,114,111,114,32,37,100,46,92,110,0,124,25,0,0,253,24,0,0,192,0,0,0,212,0,0,0,
    227,0,0,0,39,1,0,0,153,1,0,0,226,1,0,0,43,2,0,0,217,2,0,0,21,3,0,0,104,4,0,0,
    66,5,0,0,104,5,0,0,161,5,0,0,198,5,0,0,233,5,0,0,129,6,0,0,69,7,0,0,140,7,0,0,
    200,8,0,0,13,9,0,0,97,9,0,0,128,9,0,0,176,9,0,0,161,9,0,0,197,9,0,0,13,10,0,0,
    31,22,0,0,45,10,0,0,60,10,0,0,48,11,0,0,244,11,0,0,225,12,0,0,190,12,0,0,103,13,0,0,
    78,15,0,0,48,17,0,0,221,17,0,0,11,21,0,0,249,17,0,0,20,18,0,0,39,19,0,0,176,19,0,0,
    57,20,0,0,251,21,0,0,153,23,0,0,167,23,0,0);

  begin with Image do begin
    Name := 'cold_fd'; Path := Name+'.pas';
    Pool := 292; Procs := 48; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 4; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run576(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B192, B202, B208;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      192: goto B192;
      202: goto B202;
      208: goto B208;
    else D.Trap('invalid continuation') end;
  B192:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord((Cardinal(30)<32) and Odd(Cardinal(v3) shr (30 and 31)));
    if v4=0 then begin D.Step(208); goto B208 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.TestResetByte();
    D.ReturnFrame();
    Exit;
  B208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.TestResetByte();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B212, B219, B224;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      212: goto B212;
      219: goto B219;
      224: goto B224;
    else D.Trap('invalid continuation') end;
  B212:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(30)<32) and Odd(Cardinal(v2) shr (30 and 31)));
    if v3=0 then begin D.Step(224); goto B224 end else begin D.Step(219); goto B219 end;
  B219:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.StaticDisk();
    v2 := D.Argument();
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B224:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.StaticDisk();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B227, B241, B247, B253, B262, B267, B275, B276, B282, B287, B294;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      227: goto B227;
      241: goto B241;
      247: goto B247;
      253: goto B253;
      262: goto B262;
      267: goto B267;
      275: goto B275;
      276: goto B276;
      282: goto B282;
      287: goto B287;
      294: goto B294;
    else D.Trap('invalid continuation') end;
  B227:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-2147483625);
    D.ResultWord(v4);
    PC := 241;
    D.Enter(2,v5);
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    D.ResultWord(v1);
    PC := 247;
    D.Enter(2,v2);
    Exit;
  B247:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 999;
    begin D.Step(253); goto B253 end;
  B253:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(253); goto B253 end else begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 267;
    D.Enter(3,v1);
    Exit;
  B267:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(276); goto B276 end else begin D.Step(275); goto B275 end;
  B275:
    D.ReturnFrame();
    Exit;
  B276:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(247); goto B247 end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 287;
    D.Enter(3,v1);
    Exit;
  B287:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(247); goto B247 end else begin D.Step(294); goto B294 end;
  B294:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B295, B312, B320, B323, B334, B357, B363, B372, B382, B396, B404;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      295: goto B295;
      312: goto B312;
      320: goto B320;
      323: goto B323;
      334: goto B334;
      357: goto B357;
      363: goto B363;
      372: goto B372;
      382: goto B382;
      396: goto B396;
      404: goto B404;
    else D.Trap('invalid continuation') end;
  B295:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Mask^;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := v2 and not (3);
    D.Mask^ := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-2147483625);
    PC := 312;
    D.Enter(3,v4);
    Exit;
  B312:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(323); goto B323 end else begin D.Step(320); goto B320 end;
  B320:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  B323:
    D.Words[D.Check(D.Frame^+6)] := 4;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-1073741801);
    D.ResultWord(v1);
    PC := 334;
    D.Enter(2,v2);
    Exit;
  B334:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := v3 or (v5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (6));
    if Cardinal(v8)>31 then D.Trap('set element');
    v9 := LongInt(Cardinal(1) shl v8);
    v10 := v6 or (v9);
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-1073741801);
    D.ResultWord(v11);
    PC := 357;
    D.Enter(2,v12);
    Exit;
  B357:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 20000;
    begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(363); goto B363 end else begin D.Step(372); goto B372 end;
  B372:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(396); goto B396 end else begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(1073741846);
    D.ResultWord(v4);
    PC := 396;
    D.Enter(2,v5);
    Exit;
  B396:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-2147483625);
    PC := 404;
    D.Enter(3,v1);
    Exit;
  B404:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B409, B414, B420, B427, B431, B434, B441, B445, B448, B455, B460, B463, B480;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      409: goto B409;
      414: goto B414;
      420: goto B420;
      427: goto B427;
      431: goto B431;
      434: goto B434;
      441: goto B441;
      445: goto B445;
      448: goto B448;
      455: goto B455;
      460: goto B460;
      463: goto B463;
      480: goto B480;
    else D.Trap('invalid continuation') end;
  B409:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 414;
    D.Enter(5,v3);
    Exit;
  B414:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(11);
    D.ResultWord(150);
    PC := 420;
    D.Enter(4,v1);
    Exit;
  B420:
    D.ResultWord(0);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 427;
    D.Enter(3,v1);
    Exit;
  B427:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(434); goto B434 end else begin D.Step(431); goto B431 end;
  B431:
    D.ResultWord(42);
    D.ReturnFrame();
    Exit;
  B434:
    D.ResultWord(7);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 441;
    D.Enter(3,v1);
    Exit;
  B441:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(448); goto B448 end else begin D.Step(445); goto B445 end;
  B445:
    D.ResultWord(37);
    D.ReturnFrame();
    Exit;
  B448:
    D.ResultWord(2);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 455;
    D.Enter(3,v1);
    Exit;
  B455:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(463); goto B463 end else begin D.Step(460); goto B460 end;
  B460:
    D.ResultWord(56);
    D.ReturnFrame();
    Exit;
  B463:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (v4<0) or (v4>1) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(1073741846);
    D.ResultWord(0);
    PC := 480;
    D.Enter(2,v5);
    Exit;
  B480:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B482, B487, B494, B501, B505, B508, B515, B519, B522, B546, B550, B553;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      482: goto B482;
      487: goto B487;
      494: goto B494;
      501: goto B501;
      505: goto B505;
      508: goto B508;
      515: goto B515;
      519: goto B519;
      522: goto B522;
      546: goto B546;
      550: goto B550;
      553: goto B553;
    else D.Trap('invalid continuation') end;
  B482:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 487;
    D.Enter(5,v3);
    Exit;
  B487:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(91);
    D.ResultWord(50);
    PC := 494;
    D.Enter(4,v1);
    Exit;
  B494:
    D.ResultWord(0);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 501;
    D.Enter(3,v1);
    Exit;
  B501:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(508); goto B508 end else begin D.Step(505); goto B505 end;
  B505:
    D.ResultWord(42);
    D.ReturnFrame();
    Exit;
  B508:
    D.ResultWord(7);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 515;
    D.Enter(3,v1);
    Exit;
  B515:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(522); goto B522 end else begin D.Step(519); goto B519 end;
  B519:
    D.ResultWord(37);
    D.ReturnFrame();
    Exit;
  B522:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v4));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    if (v9<0) or (v9>1) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    D.ResultWord(v10);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(1073741846);
    PC := 546;
    D.Enter(3,v11);
    Exit;
  B546:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(553); goto B553 end else begin D.Step(550); goto B550 end;
  B550:
    D.ResultWord(55);
    D.ReturnFrame();
    Exit;
  B553:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B555, B563, B570, B574, B577, B588, B599, B603, B607, B609, B624, B633, B640, B656, B660, B663, B670, B674, B677, B684, B688, B691, B695, B702, B707, B710, B727;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      555: goto B555;
      563: goto B563;
      570: goto B570;
      574: goto B574;
      577: goto B577;
      588: goto B588;
      599: goto B599;
      603: goto B603;
      607: goto B607;
      609: goto B609;
      624: goto B624;
      633: goto B633;
      640: goto B640;
      656: goto B656;
      660: goto B660;
      663: goto B663;
      670: goto B670;
      674: goto B674;
      677: goto B677;
      684: goto B684;
      688: goto B688;
      691: goto B691;
      695: goto B695;
      702: goto B702;
      707: goto B707;
      710: goto B710;
      727: goto B727;
    else D.Trap('invalid continuation') end;
  B555:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 563;
    D.Enter(5,v4);
    Exit;
  B563:
    D.ResultWord(0);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 570;
    D.Enter(3,v1);
    Exit;
  B570:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(577); goto B577 end else begin D.Step(574); goto B574 end;
  B574:
    D.ResultWord(42);
    D.ReturnFrame();
    Exit;
  B577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v5<0) or (v5>1) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    v7 := Ord(v1 <> v6);
    if v7=0 then begin D.Step(727); goto B727 end else begin D.Step(588); goto B588 end;
  B588:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(609); goto B609 end else begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 603;
    D.Enter(6,v2);
    Exit;
  B603:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(609); goto B609 end else begin D.Step(607); goto B607 end;
  B607:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B609:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(1073741846);
    D.ResultWord(v5);
    PC := 624;
    D.Enter(2,v6);
    Exit;
  B624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-1073741802);
    D.ResultWord(v1);
    PC := 633;
    D.Enter(2,v2);
    Exit;
  B633:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(28);
    D.ResultWord(100);
    PC := 640;
    D.Enter(4,v1);
    Exit;
  B640:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := -(1);
    D.Words[D.Check(Int64(v2)+(v4))] := v5;
    D.ResultWord(0);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 656;
    D.Enter(3,v6);
    Exit;
  B656:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(663); goto B663 end else begin D.Step(660); goto B660 end;
  B660:
    D.ResultWord(42);
    D.ReturnFrame();
    Exit;
  B663:
    D.ResultWord(7);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 670;
    D.Enter(3,v1);
    Exit;
  B670:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(677); goto B677 end else begin D.Step(674); goto B674 end;
  B674:
    D.ResultWord(37);
    D.ReturnFrame();
    Exit;
  B677:
    D.ResultWord(4);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 684;
    D.Enter(3,v1);
    Exit;
  B684:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    if v4=0 then begin D.Step(691); goto B691 end else begin D.Step(688); goto B688 end;
  B688:
    D.ResultWord(60);
    D.ReturnFrame();
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(710); goto B710 end else begin D.Step(695); goto B695 end;
  B695:
    D.ResultWord(2);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 702;
    D.Enter(3,v1);
    Exit;
  B702:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(710); goto B710 end else begin D.Step(707); goto B707 end;
  B707:
    D.ResultWord(56);
    D.ReturnFrame();
    Exit;
  B710:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(1073741846);
    D.ResultWord(v6);
    PC := 727;
    D.Enter(2,v7);
    Exit;
  B727:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B729, B735, B745, B753, B762, B772, B782, B788;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      729: goto B729;
      735: goto B735;
      745: goto B745;
      753: goto B753;
      762: goto B762;
      772: goto B772;
      782: goto B782;
      788: goto B788;
    else D.Trap('invalid continuation') end;
  B729:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(22);
    D.ResultWord(0);
    PC := 735;
    D.Enter(2,v1);
    Exit;
  B735:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(21);
    D.ResultWord(1007616);
    PC := 745;
    D.Enter(2,v1);
    Exit;
  B745:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(21);
    D.ResultWord(3936);
    PC := 753;
    D.Enter(2,v1);
    Exit;
  B753:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(1073741845);
    D.ResultWord(0);
    PC := 762;
    D.Enter(2,v1);
    Exit;
  B762:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(1073741845);
    D.ResultWord(84);
    PC := 772;
    D.Enter(2,v1);
    Exit;
  B772:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-2147483625);
    D.ResultWord(v2);
    PC := 782;
    D.Enter(2,v3);
    Exit;
  B782:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(22);
    D.ResultWord(4);
    PC := 788;
    D.Enter(2,v1);
    Exit;
  B788:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B789, B800, B803, B805, B808, B855, B860, B864, B866, B871, B878, B883, B886, B907, B913, B926, B930, B934, B941, B943, B950, B956, B966, B971, B980, B985, B994, B1000, B1003, B1009, B1012, B1019, B1022, B1036, B1042, B1049, B1080, B1086, B1091, B1094, B1096, B1099, B1105, B1118, B1126;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      789: goto B789;
      800: goto B800;
      803: goto B803;
      805: goto B805;
      808: goto B808;
      855: goto B855;
      860: goto B860;
      864: goto B864;
      866: goto B866;
      871: goto B871;
      878: goto B878;
      883: goto B883;
      886: goto B886;
      907: goto B907;
      913: goto B913;
      926: goto B926;
      930: goto B930;
      934: goto B934;
      941: goto B941;
      943: goto B943;
      950: goto B950;
      956: goto B956;
      966: goto B966;
      971: goto B971;
      980: goto B980;
      985: goto B985;
      994: goto B994;
      1000: goto B1000;
      1003: goto B1003;
      1009: goto B1009;
      1012: goto B1012;
      1019: goto B1019;
      1022: goto B1022;
      1036: goto B1036;
      1042: goto B1042;
      1049: goto B1049;
      1080: goto B1080;
      1086: goto B1086;
      1091: goto B1091;
      1094: goto B1094;
      1096: goto B1096;
      1099: goto B1099;
      1105: goto B1105;
      1118: goto B1118;
      1126: goto B1126;
    else D.Trap('invalid continuation') end;
  B789:
    D.SaveValues();
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(803); goto B803 end end else begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 1);
    D.ResultWord(v2);
    begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Argument();
    if v1=0 then begin D.Step(808); goto B808 end else begin D.Step(805); goto B805 end;
  B805:
    D.ResultWord(35);
    D.ReturnFrame();
    Exit;
  B808:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*6);
    D.Words[D.Check(D.Frame^+18)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(4096,v7,kdDiv);
    v9 := LongInt(Int64(v5) * (v8));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+18)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v9,v11,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+18)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    if v14=0 then D.Trap('division by zero');
    v15 := KronosDivide(v12,v14,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(D.Frame^+18)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v16,v18,kdDiv);
    v20 := D.Words[D.Check(D.Frame^+18)];
    v21 := D.Words[D.Check(Int64(v20)+4)];
    v22 := LongInt(Int64(v19) + (v21));
    D.Words[D.Check(D.Frame^+8)] := v22;
    v23 := D.Words[D.Check(D.Frame^+10)];
    v24 := D.Words[D.Check(D.Frame^+18)];
    v25 := D.Words[D.Check(Int64(v24)+1)];
    if v25=0 then D.Trap('division by zero');
    v26 := KronosDivide(v23,v25,kdMod);
    D.Words[D.Check(D.Frame^+10)] := v26;
    begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 860;
    D.Enter(8,v3);
    Exit;
  B860:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    if v1=0 then begin D.Step(866); goto B866 end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B866:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(878); goto B878 end else begin D.Step(871); goto B871 end;
  B871:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 6);
    begin D.Step(883); goto B883 end;
  B878:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 6);
    begin D.Step(883); goto B883 end;
  B883:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 886;
    D.Enter(9,v1);
    Exit;
  B886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+18)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+18)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := Ord(v8 > v12);
    if v13=0 then begin D.Step(913); goto B913 end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+11)] := v4;
    begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-2147483626);
    D.ResultWord(v3);
    PC := 926;
    D.Enter(2,v4);
    Exit;
  B926:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(943); goto B943 end else begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    D.ResultWord(128);
    PC := 941;
    D.Enter(2,v1);
    Exit;
  B941:
    begin D.Step(950); goto B950 end;
  B943:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    D.ResultWord(136);
    PC := 950;
    D.Enter(2,v1);
    Exit;
  B950:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+19)] := 99;
    begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(956); goto B956 end else begin D.Step(966); goto B966 end;
  B966:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 971;
    D.Enter(3,v1);
    Exit;
  B971:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(950); goto B950 end else begin D.Step(980); goto B980 end;
  B980:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 985;
    D.Enter(3,v1);
    Exit;
  B985:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(950); goto B950 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(1003); goto B1003 end else begin D.Step(1000); goto B1000 end;
  B1000:
    D.ResultWord(37);
    D.ReturnFrame();
    Exit;
  B1003:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := v1 and (6);
    if v2=0 then begin D.Step(1012); goto B1012 end else begin D.Step(1009); goto B1009 end;
  B1009:
    D.ResultWord(57);
    D.ReturnFrame();
    Exit;
  B1012:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := v1 and (56);
    if v2=0 then begin D.Step(1022); goto B1022 end else begin D.Step(1019); goto B1019 end;
  B1019:
    D.ResultWord(30);
    D.ReturnFrame();
    Exit;
  B1022:
    D.ResultWord(-2147483626);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-2147483626);
    PC := 1036;
    D.Enter(3,v1);
    Exit;
  B1036:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1042;
    D.Enter(2,v4);
    Exit;
  B1042:
    v1 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(930); goto B930 end else begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v6,v8,v9);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Check(D.Frame^+4);
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := LongInt(Cardinal(v14) shl (2 and 31));
    Dec(D.Words[D.Check(v13)],v15);
    v16 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-2147483626);
    PC := 1080;
    D.Enter(3,v16);
    Exit;
  B1080:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1094); goto B1094 end end else begin D.Step(1086); goto B1086 end;
  B1086:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 1091;
    D.Enter(3,v1);
    Exit;
  B1091:
    v1 := D.Argument();
    v2 := v1 and (56);
    D.ResultWord(v2);
    begin D.Step(1094); goto B1094 end;
  B1094:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1099); goto B1099 end else begin D.Step(1096); goto B1096 end;
  B1096:
    D.ResultWord(30);
    D.ReturnFrame();
    Exit;
  B1099:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1126); goto B1126 end else begin D.Step(1105); goto B1105 end;
  B1105:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(855); goto B855 end else begin D.Step(1118); goto B1118 end;
  B1118:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(855); goto B855 end;
  B1126:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1128, B1138, B1155, B1159, B1197, B1206, B1216, B1226, B1234, B1249, B1262, B1280, B1287, B1292, B1301, B1311, B1319, B1320, B1329, B1338, B1345;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1128: goto B1128;
      1138: goto B1138;
      1155: goto B1155;
      1159: goto B1159;
      1197: goto B1197;
      1206: goto B1206;
      1216: goto B1216;
      1226: goto B1226;
      1234: goto B1234;
      1249: goto B1249;
      1262: goto B1262;
      1280: goto B1280;
      1287: goto B1287;
      1292: goto B1292;
      1301: goto B1301;
      1311: goto B1311;
      1319: goto B1319;
      1320: goto B1320;
      1329: goto B1329;
      1338: goto B1338;
      1345: goto B1345;
    else D.Trap('invalid continuation') end;
  B1128:
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := -(1);
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1138); goto B1138 end else begin D.Step(1155); goto B1155 end;
  B1155:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(1159); goto B1159 end;
  B1159:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*6);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 80;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+3)] := 2;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := 5;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+2)] := 1024;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v8)+4)] := 0;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+5)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+5)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(1159); goto B1159 end else begin D.Step(1197); goto B1197 end;
  B1197:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-1073741801);
    D.ResultWord(0);
    PC := 1206;
    D.Enter(2,v1);
    Exit;
  B1206:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-1073741801);
    D.ResultWord(66);
    PC := 1216;
    D.Enter(2,v1);
    Exit;
  B1216:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-1073741801);
    D.ResultWord(70);
    PC := 1226;
    D.Enter(2,v1);
    Exit;
  B1226:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-2147483625);
    PC := 1234;
    D.Enter(3,v1);
    Exit;
  B1234:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+8)] := 15;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-2147483625);
    D.ResultWord(v5);
    PC := 1249;
    D.Enter(2,v6);
    Exit;
  B1249:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+4)] := 15980544;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 8191;
    begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>8191) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1262); goto B1262 end else begin D.Step(1280); goto B1280 end;
  B1280:
    D.ResultWord(0);
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    PC := 1287;
    D.Enter(3,v1);
    Exit;
  B1287:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v2) shr (v3 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1280); goto B1280 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(1073741846);
    D.ResultWord(1);
    PC := 1301;
    D.Enter(2,v1);
    Exit;
  B1301:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(1073741846);
    PC := 1311;
    D.Enter(3,v2);
    Exit;
  B1311:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := Ord(v2 <> 1);
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+10)] := v3;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    if v6=0 then begin D.Step(1320); goto B1320 end else begin D.Step(1319); goto B1319 end;
  B1319:
    D.ReturnFrame();
    Exit;
  B1320:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-1073741801);
    D.ResultWord(4);
    PC := 1329;
    D.Enter(2,v1);
    Exit;
  B1329:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(-1073741801);
    D.ResultWord(4);
    PC := 1338;
    D.Enter(2,v1);
    Exit;
  B1338:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(23);
    D.ResultWord(208);
    PC := 1345;
    D.Enter(2,v1);
    Exit;
  B1345:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1346, B1350, B1352, B1362, B1365, B1367, B1377, B1380, B1382;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1346: goto B1346;
      1350: goto B1350;
      1352: goto B1352;
      1362: goto B1362;
      1365: goto B1365;
      1367: goto B1367;
      1377: goto B1377;
      1380: goto B1380;
      1382: goto B1382;
    else D.Trap('invalid continuation') end;
  B1346:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1350); goto B1350 end;
  B1350:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1352:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1362;
    D.Enter(10,v6);
    Exit;
  B1362:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1365); goto B1365 end;
  B1365:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1367:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1377;
    D.Enter(10,v6);
    Exit;
  B1377:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1382); goto B1382 end else begin D.Step(1380); goto B1380 end;
  B1380:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1382:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1384, B1394, B1397, B1400, B1405, B1414, B1421, B1426, B1430, B1432, B1434, B1437, B1440;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1384: goto B1384;
      1394: goto B1394;
      1397: goto B1397;
      1400: goto B1400;
      1405: goto B1405;
      1414: goto B1414;
      1421: goto B1421;
      1426: goto B1426;
      1430: goto B1430;
      1432: goto B1432;
      1434: goto B1434;
      1437: goto B1437;
      1440: goto B1440;
    else D.Trap('invalid continuation') end;
  B1384:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1397;
    D.Enter(11,v1);
    Exit;
  B1397:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    begin D.Step(1400); goto B1400 end;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 4;
    begin D.Step(1405); goto B1405 end;
  B1405:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4096);
    PC := 1414;
    D.Enter(10,v3);
    Exit;
  B1414:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=0 then begin D.Step(1426); goto B1426 end else begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1432); goto B1432 end end else begin D.Step(1430); goto B1430 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1405); goto B1405 end else begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1440); goto B1440 end else begin D.Step(1437); goto B1437 end;
  B1437:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1440); goto B1440 end;
  B1440:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1441, B1452, B1463, B1469;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1441: goto B1441;
      1452: goto B1452;
      1463: goto B1463;
      1469: goto B1469;
    else D.Trap('invalid continuation') end;
  B1441:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (1);
    if v4=0 then begin D.Step(1463); goto B1463 end else begin D.Step(1452); goto B1452 end;
  B1452:
    D.Words[D.Check(D.Frame^+6)] := 15954432;
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1469); goto B1469 end;
  B1463:
    D.Words[D.Check(D.Frame^+6)] := 15953920;
    begin D.Step(1469); goto B1469 end;
  B1469:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1478, B1488, B1499, B1505;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1478: goto B1478;
      1488: goto B1488;
      1499: goto B1499;
      1505: goto B1505;
    else D.Trap('invalid continuation') end;
  B1478:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1488); goto B1488 end;
  B1488:
    D.Words[D.Check(D.Frame^+5)] := 15954432;
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1505); goto B1505 end;
  B1499:
    D.Words[D.Check(D.Frame^+5)] := 15953920;
    begin D.Step(1505); goto B1505 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>4095) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1513, B1528, B1538, B1546, B1563, B1566, B1573, B1576, B1580, B1587, B1591, B1594, B1620, B1629, B1634, B1638, B1645, B1648, B1656;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1513: goto B1513;
      1528: goto B1528;
      1538: goto B1538;
      1546: goto B1546;
      1563: goto B1563;
      1566: goto B1566;
      1573: goto B1573;
      1576: goto B1576;
      1580: goto B1580;
      1587: goto B1587;
      1591: goto B1591;
      1594: goto B1594;
      1620: goto B1620;
      1629: goto B1629;
      1634: goto B1634;
      1638: goto B1638;
      1645: goto B1645;
      1648: goto B1648;
      1656: goto B1656;
    else D.Trap('invalid continuation') end;
  B1513:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := -(1);
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1528); goto B1528 end;
  B1528:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := v3 or (1);
    v5 := v4 and not (2);
    D.Words[D.Check(Int64(v1)+12)] := v5;
    begin D.Step(1546); goto B1546 end;
  B1538:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := v3 and not (1);
    v5 := v4 or (2);
    D.Words[D.Check(Int64(v1)+12)] := v5;
    begin D.Step(1546); goto B1546 end;
  B1546:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 6);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(224);
    D.ResultWord(v5);
    D.TestResetByte();
    D.ResultWord(1);
    D.ResultWord(225);
    D.StaticDisk();
    v6 := D.Argument();
    v7 := D.Argument();
    v8 := Ord((Cardinal(v7)<32) and Odd(Cardinal(v6) shr (v7 and 31)));
    if v8=0 then begin D.Step(1566); goto B1566 end else begin D.Step(1563); goto B1563 end;
  B1563:
    D.ResultWord(62);
    D.ReturnFrame();
    Exit;
  B1566:
    D.ResultWord(3);
    D.ResultWord(225);
    D.StaticDisk();
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    if v3=0 then begin D.Step(1576); goto B1576 end else begin D.Step(1573); goto B1573 end;
  B1573:
    D.ResultWord(62);
    D.ReturnFrame();
    Exit;
  B1576:
    D.Words[D.Check(D.Frame^+5)] := 1000;
    begin D.Step(1580); goto B1580 end;
  B1580:
    D.ResultWord(0);
    D.ResultWord(225);
    D.StaticDisk();
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    if v3=0 then begin D.Step(1634); goto B1634 end else begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1594); goto B1594 end else begin D.Step(1591); goto B1591 end;
  B1591:
    D.ResultWord(56);
    D.ReturnFrame();
    Exit;
  B1594:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(224);
    D.ResultWord(v5);
    D.TestResetByte();
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (12));
    v8 := D.Check(v7);
    D.Words[v8] := D.Words[v8] and not (1 shl 2);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+12)];
    D.ResultWord(224);
    D.ResultWord(v10);
    D.TestResetByte();
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 400;
    begin D.Step(1620); goto B1620 end;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1620); goto B1620 end else begin D.Step(1629); goto B1629 end;
  B1629:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1580); goto B1580 end;
  B1634:
    D.Words[D.Check(D.Frame^+6)] := 50000;
    begin D.Step(1638); goto B1638 end;
  B1638:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1648); goto B1648 end else begin D.Step(1645); goto B1645 end;
  B1645:
    D.ResultWord(55);
    D.ReturnFrame();
    Exit;
  B1648:
    D.ResultWord(2);
    D.ResultWord(225);
    D.StaticDisk();
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1638); goto B1638 end else begin D.Step(1656); goto B1656 end;
  B1656:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1665, B1679, B1683, B1687, B1689, B1696, B1717, B1727, B1735, B1747, B1750, B1757, B1760, B1765, B1775, B1780, B1785, B1790, B1819, B1828, B1830, B1834, B1841, B1844, B1852;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1665: goto B1665;
      1679: goto B1679;
      1683: goto B1683;
      1687: goto B1687;
      1689: goto B1689;
      1696: goto B1696;
      1717: goto B1717;
      1727: goto B1727;
      1735: goto B1735;
      1747: goto B1747;
      1750: goto B1750;
      1757: goto B1757;
      1760: goto B1760;
      1765: goto B1765;
      1775: goto B1775;
      1780: goto B1780;
      1785: goto B1785;
      1790: goto B1790;
      1819: goto B1819;
      1828: goto B1828;
      1830: goto B1830;
      1834: goto B1834;
      1841: goto B1841;
      1844: goto B1844;
      1852: goto B1852;
    else D.Trap('invalid continuation') end;
  B1665:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>1) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(1696); goto B1696 end else begin D.Step(1679); goto B1679 end;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1683;
    D.Enter(16,v2);
    Exit;
  B1683:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(1689); goto B1689 end else begin D.Step(1687); goto B1687 end;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1689:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>1) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    begin D.Step(1696); goto B1696 end;
  B1696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := LongInt(Int64(v1) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v9<0) or (v9>1) then D.Trap('range');
    v10 := -(1);
    D.Words[D.Check(Int64(v8)+(v9))] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1717); goto B1717 end;
  B1717:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := v3 or (1);
    v5 := v4 and not (2);
    D.Words[D.Check(Int64(v1)+12)] := v5;
    begin D.Step(1735); goto B1735 end;
  B1727:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := v3 and not (1);
    v5 := v4 or (2);
    D.Words[D.Check(Int64(v1)+12)] := v5;
    begin D.Step(1735); goto B1735 end;
  B1735:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(224);
    D.ResultWord(v2);
    D.TestResetByte();
    D.ResultWord(1);
    D.ResultWord(225);
    D.StaticDisk();
    v3 := D.Argument();
    v4 := D.Argument();
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v3) shr (v4 and 31)));
    if v5=0 then begin D.Step(1750); goto B1750 end else begin D.Step(1747); goto B1747 end;
  B1747:
    D.ResultWord(62);
    D.ReturnFrame();
    Exit;
  B1750:
    D.ResultWord(3);
    D.ResultWord(225);
    D.StaticDisk();
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    if v3=0 then begin D.Step(1760); goto B1760 end else begin D.Step(1757); goto B1757 end;
  B1757:
    D.ResultWord(62);
    D.ReturnFrame();
    Exit;
  B1760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1775); goto B1775 end else begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := -(v1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (12));
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] and not (1 shl 6);
    begin D.Step(1780); goto B1780 end;
  B1775:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 6);
    begin D.Step(1780); goto B1780 end;
  B1780:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(224);
    D.ResultWord(v2);
    D.TestResetByte();
    begin D.Step(1785); goto B1785 end;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1830); goto B1830 end else begin D.Step(1790); goto B1790 end;
  B1790:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 2);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(224);
    D.ResultWord(v5);
    D.TestResetByte();
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (12));
    v8 := D.Check(v7);
    D.Words[v8] := D.Words[v8] and not (1 shl 2);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+12)];
    D.ResultWord(224);
    D.ResultWord(v10);
    D.TestResetByte();
    v11 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v11)],1);
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 400;
    begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1819); goto B1819 end else begin D.Step(1828); goto B1828 end;
  B1828:
    begin D.Step(1785); goto B1785 end;
  B1830:
    D.Words[D.Check(D.Frame^+7)] := 20000;
    begin D.Step(1834); goto B1834 end;
  B1834:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1844); goto B1844 end else begin D.Step(1841); goto B1841 end;
  B1841:
    D.ResultWord(55);
    D.ReturnFrame();
    Exit;
  B1844:
    D.ResultWord(2);
    D.ResultWord(225);
    D.StaticDisk();
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1834); goto B1834 end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1861, B1890, B1896, B1903, B1908, B1913, B1920, B1925;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1861: goto B1861;
      1890: goto B1890;
      1896: goto B1896;
      1903: goto B1903;
      1908: goto B1908;
      1913: goto B1913;
      1920: goto B1920;
      1925: goto B1925;
    else D.Trap('invalid continuation') end;
  B1861:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>1) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v3,v8,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+13)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    if (v14<0) or (v14>1) then D.Trap('range');
    v15 := D.Check(Int64(v13)+Int64(v14)*3);
    v16 := D.Words[D.Check(Int64(v15)+0)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v11,v16,kdDiv);
    v18 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v10);
    D.ResultWord(v17);
    PC := 1890;
    D.Enter(17,v18);
    Exit;
  B1890:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(1903); goto B1903 end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 3);
    begin D.Step(1908); goto B1908 end;
  B1903:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 3);
    begin D.Step(1908); goto B1908 end;
  B1908:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    if v2=0 then begin D.Step(1920); goto B1920 end else begin D.Step(1913); goto B1913 end;
  B1913:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 4);
    begin D.Step(1925); goto B1925 end;
  B1920:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 4);
    begin D.Step(1925); goto B1925 end;
  B1925:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(224);
    D.ResultWord(v2);
    D.TestResetByte();
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1932, B1970, B1974, B1976, B2038, B2044, B2049, B2054, B2059, B2064, B2070, B2079, B2086, B2092, B2112, B2122, B2131, B2133, B2156, B2160, B2170, B2175, B2178, B2190, B2215, B2221, B2246;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1932: goto B1932;
      1970: goto B1970;
      1974: goto B1974;
      1976: goto B1976;
      2038: goto B2038;
      2044: goto B2044;
      2049: goto B2049;
      2054: goto B2054;
      2059: goto B2059;
      2064: goto B2064;
      2070: goto B2070;
      2079: goto B2079;
      2086: goto B2086;
      2092: goto B2092;
      2112: goto B2112;
      2122: goto B2122;
      2131: goto B2131;
      2133: goto B2133;
      2156: goto B2156;
      2160: goto B2160;
      2170: goto B2170;
      2175: goto B2175;
      2178: goto B2178;
      2190: goto B2190;
      2215: goto B2215;
      2221: goto B2221;
      2246: goto B2246;
    else D.Trap('invalid continuation') end;
  B1932:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>1) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*3);
    v9 := D.Words[D.Check(Int64(v8)+2)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v4,v9,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+13)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    if (v14<0) or (v14>1) then D.Trap('range');
    v15 := D.Check(Int64(v13)+Int64(v14)*3);
    v16 := D.Words[D.Check(Int64(v15)+2)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v11,v16,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 1970;
    D.Enter(18,v20);
    Exit;
  B1970:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1976:
    D.Words[D.Check(D.Frame^+12)] := 15953920;
    D.Words[D.Check(D.Frame^+13)] := 15954432;
    D.ResultWord(226);
    D.ResultWord(0);
    D.TestResetByte();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] and not (1 shl 7);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(224);
    D.ResultWord(v5);
    D.TestResetByte();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v9<0) or (v9>1) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*3);
    v11 := D.Words[D.Check(Int64(v10)+0)];
    if v11=0 then D.Trap('division by zero');
    v12 := KronosDivide(v6,v11,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+13)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    if (v16<0) or (v16>1) then D.Trap('range');
    v17 := D.Check(Int64(v15)+Int64(v16)*3);
    v18 := D.Words[D.Check(Int64(v17)+0)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v13,v18,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v19;
    v20 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v20,0)] := Byte(0);
    v21 := D.Words[D.Check(D.Frame^+13)];
    D.Bytes[D.ByteIndex(v21,0)] := Byte(0);
    v22 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(2);
    D.ResultWord(161);
    PC := 2038;
    D.Enter(14,v22);
    Exit;
  B2038:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    D.ResultWord(254);
    PC := 2044;
    D.Enter(14,v1);
    Exit;
  B2044:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 2049;
    D.Enter(14,v2);
    Exit;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 2054;
    D.Enter(14,v2);
    Exit;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 2059;
    D.Enter(14,v2);
    Exit;
  B2059:
    D.Words[D.Check(D.Frame^+8)] := 7;
    D.Words[D.Check(D.Frame^+14)] := 33;
    begin D.Step(2064); goto B2064 end;
  B2064:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 2070;
    D.Enter(14,v2);
    Exit;
  B2070:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2064); goto B2064 end else begin D.Step(2079); goto B2079 end;
  B2079:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(34);
    D.ResultWord(161);
    PC := 2086;
    D.Enter(14,v1);
    Exit;
  B2086:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(35);
    D.ResultWord(v1);
    PC := 2092;
    D.Enter(14,v2);
    Exit;
  B2092:
    D.ResultWord(226);
    D.ResultWord(64);
    D.TestResetByte();
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 7);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    D.ResultWord(224);
    D.ResultWord(v5);
    D.TestResetByte();
    D.ResultWord(226);
    D.ResultWord(72);
    D.TestResetByte();
    begin D.Step(2112); goto B2112 end;
  B2112:
    D.ResultWord(0);
    D.ResultWord(-2147483424);
    D.StaticDisk();
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2131); goto B2131 end end else begin D.Step(2122); goto B2122 end;
  B2122:
    D.ResultWord(1);
    D.ResultWord(-2147483424);
    D.StaticDisk();
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    begin D.Step(2131); goto B2131 end;
  B2131:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2133); goto B2133 end;
  B2133:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := v3 and not (131);
    D.Words[D.Check(Int64(v1)+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    D.ResultWord(224);
    D.ResultWord(v6);
    D.TestResetByte();
    D.ResultWord(1);
    D.ResultWord(-2147483424);
    D.StaticDisk();
    v7 := D.Argument();
    v8 := D.Argument();
    v9 := Ord((Cardinal(v8)<32) and Odd(Cardinal(v7) shr (v8 and 31)));
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(2160); goto B2160 end else begin D.Step(2156); goto B2156 end;
  B2156:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(2178); goto B2178 end;
  B2160:
    D.ResultWord(3);
    D.ResultWord(-2147483424);
    D.StaticDisk();
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    if v3=0 then begin D.Step(2175); goto B2175 end else begin D.Step(2170); goto B2170 end;
  B2170:
    D.Words[D.Check(D.Frame^+7)] := 59;
    begin D.Step(2178); goto B2178 end;
  B2175:
    D.Words[D.Check(D.Frame^+7)] := 60;
    begin D.Step(2178); goto B2178 end;
  B2178:
    D.ResultWord(226);
    D.ResultWord(0);
    D.TestResetByte();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 511;
    begin D.Step(2190); goto B2190 end;
  B2190:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>511) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(Int64(v4)+36);
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (2));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2190); goto B2190 end else begin D.Step(2215); goto B2215 end;
  B2215:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+14)] := 511;
    begin D.Step(2221); goto B2221 end;
  B2221:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>511) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(Int64(v4)+35);
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (2));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2221); goto B2221 end else begin D.Step(2246); goto B2246 end;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2248, B2269, B2316;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2248: goto B2248;
      2269: goto B2269;
      2316: goto B2316;
    else D.Trap('invalid continuation') end;
  B2248:
    D.Reserve(2);
    D.ResultWord(-2147483423);
    D.ResultWord(139);
    D.TestResetByte();
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 0;
    D.ResultWord(226);
    D.ResultWord(0);
    D.TestResetByte();
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(2269); goto B2269 end;
  B2269:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := -(1);
    D.Words[D.Check(Int64(v2)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>1) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*3);
    D.Words[D.Check(Int64(v8)+0)] := 4;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+13)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v11<0) or (v11>1) then D.Trap('range');
    v12 := D.Check(Int64(v10)+Int64(v11)*3);
    D.Words[D.Check(Int64(v12)+1)] := 306;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+13)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    if (v15<0) or (v15>1) then D.Trap('range');
    v16 := D.Check(Int64(v14)+Int64(v15)*3);
    D.Words[D.Check(Int64(v16)+2)] := 16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v17) + (1));
    D.Words[D.Check(D.Frame^+4)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := Ord(v18 > v19);
    if v20=0 then begin D.Step(2269); goto B2269 end else begin D.Step(2316); goto B2316 end;
  B2316:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2317, B2327, B2330, B2333, B2351, B2353, B2359, B2366, B2370, B2371, B2375, B2377, B2379, B2382, B2386, B2400;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2317: goto B2317;
      2327: goto B2327;
      2330: goto B2330;
      2333: goto B2333;
      2351: goto B2351;
      2353: goto B2353;
      2359: goto B2359;
      2366: goto B2366;
      2370: goto B2370;
      2371: goto B2371;
      2375: goto B2375;
      2377: goto B2377;
      2379: goto B2379;
      2382: goto B2382;
      2386: goto B2386;
      2400: goto B2400;
    else D.Trap('invalid continuation') end;
  B2317:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2333); goto B2333 end else begin D.Step(2327); goto B2327 end;
  B2327:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 2330;
    D.Enter(20,v1);
    Exit;
  B2330:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+14)] := 1;
    begin D.Step(2333); goto B2333 end;
  B2333:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v5) + (7));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(2400); goto B2400 end else begin D.Step(2351); goto B2351 end;
  B2351:
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(2353); goto B2353 end;
  B2353:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2359;
    D.Enter(19,v3);
    Exit;
  B2359:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=0 then begin D.Step(2371); goto B2371 end else begin D.Step(2366); goto B2366 end;
  B2366:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 2370;
    D.Enter(16,v1);
    Exit;
  B2370:
    v1 := D.Argument();
    begin D.Step(2371); goto B2371 end;
  B2371:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2377); goto B2377 end end else begin D.Step(2375); goto B2375 end;
  B2375:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2377); goto B2377 end;
  B2377:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2353); goto B2353 end else begin D.Step(2379); goto B2379 end;
  B2379:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2386); goto B2386 end else begin D.Step(2382); goto B2382 end;
  B2382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B2386:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],128);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2400); goto B2400 end;
  B2400:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2401, B2403, B2413;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2401: goto B2401;
      2403: goto B2403;
      2413: goto B2413;
    else D.Trap('invalid continuation') end;
  B2401:
    D.Reserve(1);
    begin D.Step(2403); goto B2403 end;
  B2403:
    D.ResultWord(1);
    D.ResultWord(-2147483646);
    D.StaticDisk();
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    if v3=0 then begin D.Step(2403); goto B2403 end else begin D.Step(2413); goto B2413 end;
  B2413:
    D.ResultWord(2);
    D.StaticDisk();
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := v3 or (16);
    D.ResultWord(-2147483646);
    D.ResultWord(v4);
    D.TestResetByte();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (127);
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2432, B2444, B2463;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2432: goto B2432;
      2444: goto B2444;
      2463: goto B2463;
    else D.Trap('invalid continuation') end;
  B2432:
    D.Reserve(1);
    D.ResultWord(1);
    D.ResultWord(-2147483646);
    D.StaticDisk();
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    if v3=0 then begin D.Step(2463); goto B2463 end else begin D.Step(2444); goto B2444 end;
  B2444:
    D.ResultWord(2);
    D.StaticDisk();
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := v3 or (16);
    D.ResultWord(-2147483646);
    D.ResultWord(v4);
    D.TestResetByte();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (127);
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B2463:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2465, B2466, B2476;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2465: goto B2465;
      2466: goto B2466;
      2476: goto B2476;
    else D.Trap('invalid continuation') end;
  B2465:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(2466); goto B2466 end;
  B2466:
    D.ResultWord(0);
    D.ResultWord(-2147483646);
    D.StaticDisk();
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    if v3=0 then begin D.Step(2466); goto B2466 end else begin D.Step(2476); goto B2476 end;
  B2476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.TestResetByte();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2480, B2487, B2490, B2493, B2494, B2500;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2480: goto B2480;
      2487: goto B2487;
      2490: goto B2490;
      2493: goto B2493;
      2494: goto B2494;
      2500: goto B2500;
    else D.Trap('invalid continuation') end;
  B2480:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 30);
    if v3=0 then begin D.Step(2494); goto B2494 end else begin D.Step(2487); goto B2487 end;
  B2487:
    D.ResultWord(13);
    PC := 2490;
    D.Enter(25,D.Frame^);
    Exit;
  B2490:
    D.ResultWord(10);
    PC := 2493;
    D.Enter(25,D.Frame^);
    Exit;
  B2493:
    D.ReturnFrame();
    Exit;
  B2494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    D.ResultWord(v2);
    PC := 2500;
    D.Enter(25,D.Frame^);
    Exit;
  B2500:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2501;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2501: goto B2501;
    else D.Trap('invalid continuation') end;
  B2501:
    D.Reserve(4);
    D.ResultWord(-2147483641);
    D.ResultWord(54);
    D.TestResetByte();
    D.ResultWord(6);
    D.ResultWord(13);
    D.TestResetByte();
    D.ResultWord(6);
    D.ResultWord(0);
    D.TestResetByte();
    D.ResultWord(-2147483646);
    D.ResultWord(0);
    D.TestResetByte();
    D.ResultWord(-2147483646);
    D.ResultWord(0);
    D.TestResetByte();
    D.ResultWord(-2147483646);
    D.ResultWord(0);
    D.TestResetByte();
    D.ResultWord(-2147483646);
    D.ResultWord(0);
    D.TestResetByte();
    D.ResultWord(-2147483646);
    D.ResultWord(64);
    D.TestResetByte();
    D.ResultWord(-2147483646);
    D.ResultWord(206);
    D.TestResetByte();
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+15)] := 7;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    D.ResultWord(-2147483646);
    D.ResultWord(v3);
    D.TestResetByte();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2573, B2587, B2595, B2604;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2573: goto B2573;
      2587: goto B2587;
      2595: goto B2595;
      2604: goto B2604;
    else D.Trap('invalid continuation') end;
  B2573:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2604); goto B2604 end else begin D.Step(2587); goto B2587 end;
  B2587:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 2595;
    D.Enter(24,v5);
    Exit;
  B2595:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2587); goto B2587 end else begin D.Step(2604); goto B2604 end;
  B2604:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2605;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2605: goto B2605;
    else D.Trap('invalid continuation') end;
  B2605:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Pool()+12;
    D.ForwardWords(v2,v3,14);
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+12)] := 0;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+11)] := 53;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2620, B2650, B2654, B2664, B2671, B2678, B2679, B2681, B2710, B2717, B2724, B2736, B2738, B2746, B2747, B2749, B2752, B2758, B2774, B2781, B2788, B2799, B2810, B2817, B2824, B2835, B2846, B2849, B2863;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      2620: goto B2620;
      2650: goto B2650;
      2654: goto B2654;
      2664: goto B2664;
      2671: goto B2671;
      2678: goto B2678;
      2679: goto B2679;
      2681: goto B2681;
      2710: goto B2710;
      2717: goto B2717;
      2724: goto B2724;
      2736: goto B2736;
      2738: goto B2738;
      2746: goto B2746;
      2747: goto B2747;
      2749: goto B2749;
      2752: goto B2752;
      2758: goto B2758;
      2774: goto B2774;
      2781: goto B2781;
      2788: goto B2788;
      2799: goto B2799;
      2810: goto B2810;
      2817: goto B2817;
      2824: goto B2824;
      2835: goto B2835;
      2846: goto B2846;
      2849: goto B2849;
      2863: goto B2863;
    else D.Trap('invalid continuation') end;
  B2620:
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 < 0);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Abs(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v6)+11)] := 256;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    D.Words[D.Check(Int64(v7)+12)] := v9;
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+21)];
    v12 := Ord((Cardinal(7)<32) and Odd(Cardinal(v11) shr (7 and 31)));
    v13 := Ord(v12=0);
    if v13=0 then begin D.Step(2654); goto B2654 end else begin D.Step(2650); goto B2650 end;
  B2650:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+20)] := 1;
    begin D.Step(2654); goto B2654 end;
  B2654:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := Ord(v5 < 1);
    if v6=0 then begin D.Step(2671); goto B2671 end else begin D.Step(2664); goto B2664 end;
  B2664:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v1)+20)] := v4;
    begin D.Step(2671); goto B2671 end;
  B2671:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 > 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2679); goto B2679 end end else begin D.Step(2678); goto B2678 end;
  B2678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    begin D.Step(2679); goto B2679 end;
  B2679:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2710); goto B2710 end else begin D.Step(2681); goto B2681 end;
  B2681:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := KronosDivide(v1,10,kdMod);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := KronosDivide(v3,10,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Check(Int64(v5)+20);
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (12));
    Dec(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    if (v12<0) or (v12>255) then D.Trap('range');
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Check(Int64(v13)+48);
    D.Bytes[D.ByteIndex(v10,v12)] := Byte(v14);
    begin D.Step(2671); goto B2671 end;
  B2710:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(2774); goto B2774 end else begin D.Step(2717); goto B2717 end;
  B2717:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(6)<32) and Odd(Cardinal(v2) shr (6 and 31)));
    if v3=0 then begin D.Step(2774); goto B2774 end else begin D.Step(2724); goto B2724 end;
  B2724:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(2738); goto B2738 end else begin D.Step(2736); goto B2736 end;
  B2736:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(2738); goto B2738 end;
  B2738:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := 18 and (v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2747); goto B2747 end end else begin D.Step(2746); goto B2746 end;
  B2746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    begin D.Step(2747); goto B2747 end;
  B2747:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2752); goto B2752 end else begin D.Step(2749); goto B2749 end;
  B2749:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2752); goto B2752 end;
  B2752:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(2774); goto B2774 end else begin D.Step(2758); goto B2758 end;
  B2758:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    if (v6<0) or (v6>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(48);
    begin D.Step(2752); goto B2752 end;
  B2774:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(4)<32) and Odd(Cardinal(v2) shr (4 and 31)));
    if v3=0 then begin D.Step(2810); goto B2810 end else begin D.Step(2781); goto B2781 end;
  B2781:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=0 then begin D.Step(2799); goto B2799 end else begin D.Step(2788); goto B2788 end;
  B2788:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(45);
    D.ReturnFrame();
    Exit;
  B2799:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(32);
    D.ReturnFrame();
    Exit;
  B2810:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(2846); goto B2846 end else begin D.Step(2817); goto B2817 end;
  B2817:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if v3=0 then begin D.Step(2835); goto B2835 end else begin D.Step(2824); goto B2824 end;
  B2824:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(45);
    D.ReturnFrame();
    Exit;
  B2835:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(43);
    D.ReturnFrame();
    Exit;
  B2846:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(2863); goto B2863 end else begin D.Step(2849); goto B2849 end;
  B2849:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    if (v6<0) or (v6>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(45);
    begin D.Step(2863); goto B2863 end;
  B2863:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2864, B2877, B2885, B2891, B2913, B2928, B2936, B2940, B2950, B2957, B2964, B2967, B2969, B3009, B3016, B3023, B3035, B3037, B3043, B3059;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2864: goto B2864;
      2877: goto B2877;
      2885: goto B2885;
      2891: goto B2891;
      2913: goto B2913;
      2928: goto B2928;
      2936: goto B2936;
      2940: goto B2940;
      2950: goto B2950;
      2957: goto B2957;
      2964: goto B2964;
      2967: goto B2967;
      2969: goto B2969;
      3009: goto B3009;
      3016: goto B3016;
      3023: goto B3023;
      3035: goto B3035;
      3037: goto B3037;
      3043: goto B3043;
      3059: goto B3059;
    else D.Trap('invalid continuation') end;
  B2864:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := Ord((Cardinal(5)<32) and Odd(Cardinal(v4) shr (5 and 31)));
    if v5=0 then begin D.Step(2885); goto B2885 end else begin D.Step(2877); goto B2877 end;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,5);
    begin D.Step(2891); goto B2891 end;
  B2885:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+7;
    D.ForwardWords(v1,v2,5);
    begin D.Step(2891); goto B2891 end;
  B2891:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+11)] := 256;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    D.Words[D.Check(Int64(v5)+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+21)];
    v10 := Ord((Cardinal(3)<32) and Odd(Cardinal(v9) shr (3 and 31)));
    if v10=0 then begin D.Step(2928); goto B2928 end else begin D.Step(2913); goto B2913 end;
  B2913:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+17)];
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(v8);
    begin D.Step(2928); goto B2928 end;
  B2928:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(7)<32) and Odd(Cardinal(v2) shr (7 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2940); goto B2940 end else begin D.Step(2936); goto B2936 end;
  B2936:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+20)] := 1;
    begin D.Step(2940); goto B2940 end;
  B2940:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+20)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := Ord(v5 < 1);
    if v6=0 then begin D.Step(2957); goto B2957 end else begin D.Step(2950); goto B2950 end;
  B2950:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(Int64(v1)+20)] := v4;
    begin D.Step(2957); goto B2957 end;
  B2957:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 > 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2967); goto B2967 end end else begin D.Step(2964); goto B2964 end;
  B2964:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.ResultWord(v2);
    begin D.Step(2967); goto B2967 end;
  B2967:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3009); goto B3009 end else begin D.Step(2969); goto B2969 end;
  B2969:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v2 and (v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (12));
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+12)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if (v12<0) or (v12>16) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v11,v12)];
    D.Bytes[D.ByteIndex(v8,v10)] := Byte(v13);
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+18)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := v16 and not (v17);
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(RorDWord(Cardinal(v18),v19 and 31));
    D.Words[D.Check(Int64(v14)+18)] := v20;
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Check(Int64(v21)+20);
    Dec(D.Words[D.Check(v22)],1);
    begin D.Step(2957); goto B2957 end;
  B3009:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(3059); goto B3059 end else begin D.Step(3016); goto B3016 end;
  B3016:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(6)<32) and Odd(Cardinal(v2) shr (6 and 31)));
    if v3=0 then begin D.Step(3059); goto B3059 end else begin D.Step(3023); goto B3023 end;
  B3023:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(3037); goto B3037 end else begin D.Step(3035); goto B3035 end;
  B3035:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3037); goto B3037 end;
  B3037:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(3059); goto B3059 end else begin D.Step(3043); goto B3043 end;
  B3043:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    if (v6<0) or (v6>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(48);
    begin D.Step(3037); goto B3037 end;
  B3059:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3060, B3079, B3080, B3089, B3091, B3102, B3109, B3127, B3130, B3156, B3157, B3164, B3171, B3183, B3190, B3218, B3225, B3237, B3261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3060: goto B3060;
      3079: goto B3079;
      3080: goto B3080;
      3089: goto B3089;
      3091: goto B3091;
      3102: goto B3102;
      3109: goto B3109;
      3127: goto B3127;
      3130: goto B3130;
      3156: goto B3156;
      3157: goto B3157;
      3164: goto B3164;
      3171: goto B3171;
      3183: goto B3183;
      3190: goto B3190;
      3218: goto B3218;
      3225: goto B3225;
      3237: goto B3237;
      3261: goto B3261;
    else D.Trap('invalid continuation') end;
  B3060:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+12)] := 0;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+11)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(3080); goto B3080 end else begin D.Step(3079); goto B3079 end;
  B3079:
    D.ReturnFrame();
    Exit;
  B3080:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := 192 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3157); goto B3157 end else begin D.Step(3089); goto B3089 end;
  B3089:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(3091); goto B3091 end;
  B3091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1048575) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(3156); goto B3156 end else begin D.Step(3102); goto B3102 end;
  B3102:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 >= 127);
    if v3=0 then begin D.Step(3130); goto B3130 end else begin D.Step(3109); goto B3109 end;
  B3109:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Bytes[D.ByteIndex(v2,127)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(127);
    D.ResultWord(127);
    PC := 3127;
    D.Enter(27,v8);
    Exit;
  B3127:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+13)] := 0;
    begin D.Step(3130); goto B3130 end;
  B3130:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+13)];
    if (v4<0) or (v4>127) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>1048575) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (13));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(3091); goto B3091 end;
  B3156:
    D.ReturnFrame();
    Exit;
  B3157:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(7)<32) and Odd(Cardinal(v2) shr (7 and 31)));
    if v3=0 then begin D.Step(3218); goto B3218 end else begin D.Step(3164); goto B3164 end;
  B3164:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 <= 255);
    if v3=0 then begin D.Step(3261); goto B3261 end else begin D.Step(3171); goto B3171 end;
  B3171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if (v3<0) or (v3>1048575) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    if v4=0 then begin D.Step(3261); goto B3261 end else begin D.Step(3183); goto B3183 end;
  B3183:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(3261); goto B3261 end else begin D.Step(3190); goto B3190 end;
  B3190:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    if (v7<0) or (v7>1048575) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (11));
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Check(Int64(v11)+20);
    Dec(D.Words[D.Check(v12)],1);
    begin D.Step(3164); goto B3164 end;
  B3218:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 <= 255);
    if v3=0 then begin D.Step(3261); goto B3261 end else begin D.Step(3225); goto B3225 end;
  B3225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    if (v3<0) or (v3>1048575) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    if v4=0 then begin D.Step(3261); goto B3261 end else begin D.Step(3237); goto B3237 end;
  B3237:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    if (v7<0) or (v7>1048575) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (11));
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(3218); goto B3218 end;
  B3261:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3262, B3270, B3276;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3262: goto B3262;
      3270: goto B3270;
      3276: goto B3276;
    else D.Trap('invalid continuation') end;
  B3262:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := KronosDivide(v2,10,kdDiv);
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(3276); goto B3276 end else begin D.Step(3270); goto B3270 end;
  B3270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := KronosDivide(v1,10,kdDiv);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 3276;
    D.Enter(34,v3);
    Exit;
  B3276:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := KronosDivide(v7,10,kdMod);
    v9 := D.Check(Int64(v8)+48);
    D.Bytes[D.ByteIndex(v3,v6)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := LongInt(Int64(v11) + (11));
    Inc(D.Words[D.Check(v12)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3297, B3317, B3324, B3329, B3334, B3338, B3352, B3357, B3362, B3364, B3369, B3402, B3406, B3416;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      3297: goto B3297;
      3317: goto B3317;
      3324: goto B3324;
      3329: goto B3329;
      3334: goto B3334;
      3338: goto B3338;
      3352: goto B3352;
      3357: goto B3357;
      3362: goto B3362;
      3364: goto B3364;
      3369: goto B3369;
      3402: goto B3402;
      3406: goto B3406;
      3416: goto B3416;
    else D.Trap('invalid continuation') end;
  B3297:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+11)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+12)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Bytes[D.ByteIndex(v4,0)] := Byte(123);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(3317); goto B3317 end;
  B3317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+18)];
    v4 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v3) shr (v1 and 31)));
    if v4=0 then begin D.Step(3329); goto B3329 end else begin D.Step(3324); goto B3324 end;
  B3324:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3406); goto B3406 end;
  B3329:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(3406); goto B3406 end else begin D.Step(3334); goto B3334 end;
  B3334:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3352); goto B3352 end else begin D.Step(3338); goto B3338 end;
  B3338:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(44);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (11));
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(3352); goto B3352 end;
  B3352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(3364); goto B3364 end else begin D.Step(3357); goto B3357 end;
  B3357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 3362;
    D.Enter(34,D.Frame^);
    Exit;
  B3362:
    begin D.Step(3402); goto B3402 end;
  B3364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 3369;
    D.Enter(34,D.Frame^);
    Exit;
  B3369:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(46);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (11));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    if (v10<0) or (v10>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v8,v10)] := Byte(46);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) + (11));
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) - (1));
    D.ResultWord(v14);
    PC := 3402;
    D.Enter(34,D.Frame^);
    Exit;
  B3402:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3406); goto B3406 end;
  B3406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 > 32);
    if v3=0 then begin D.Step(3317); goto B3317 end else begin D.Step(3416); goto B3416 end;
  B3416:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(125);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (11));
    Inc(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B3431, B3457, B3463, B3470, B3492, B3503, B3511, B3515, B3534, B3537, B3538, B3562, B3566, B3574, B3585, B3602, B3605, B3608, B3611, B3640, B3654, B3664, B3667, B3668, B3680, B3682, B3707, B3713, B3716, B3717, B3728, B3769, B3776, B3783, B3795, B3797, B3803, B3819, B3825, B3828, B3835, B3842, B3853, B3864, B3871, B3878, B3889, B3900, B3903, B3917;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      3431: goto B3431;
      3457: goto B3457;
      3463: goto B3463;
      3470: goto B3470;
      3492: goto B3492;
      3503: goto B3503;
      3511: goto B3511;
      3515: goto B3515;
      3534: goto B3534;
      3537: goto B3537;
      3538: goto B3538;
      3562: goto B3562;
      3566: goto B3566;
      3574: goto B3574;
      3585: goto B3585;
      3602: goto B3602;
      3605: goto B3605;
      3608: goto B3608;
      3611: goto B3611;
      3640: goto B3640;
      3654: goto B3654;
      3664: goto B3664;
      3667: goto B3667;
      3668: goto B3668;
      3680: goto B3680;
      3682: goto B3682;
      3707: goto B3707;
      3713: goto B3713;
      3716: goto B3716;
      3717: goto B3717;
      3728: goto B3728;
      3769: goto B3769;
      3776: goto B3776;
      3783: goto B3783;
      3795: goto B3795;
      3797: goto B3797;
      3803: goto B3803;
      3819: goto B3819;
      3825: goto B3825;
      3828: goto B3828;
      3835: goto B3835;
      3842: goto B3842;
      3853: goto B3853;
      3864: goto B3864;
      3871: goto B3871;
      3878: goto B3878;
      3889: goto B3889;
      3900: goto B3900;
      3903: goto B3903;
      3917: goto B3917;
    else D.Trap('invalid continuation') end;
  B3431:
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord((Cardinal(31)<32) and Odd(Cardinal(v2) shr (31 and 31)));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v8 := v6 and not (v7);
    D.Words[D.Check(Int64(v4)+18)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+21)];
    v11 := Ord((Cardinal(7)<32) and Odd(Cardinal(v10) shr (7 and 31)));
    if v11=0 then begin D.Step(3503); goto B3503 end else begin D.Step(3457); goto B3457 end;
  B3457:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3503); goto B3503 end else begin D.Step(3463); goto B3463 end;
  B3463:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(3492); goto B3492 end else begin D.Step(3470); goto B3470 end;
  B3470:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 255;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(Int64(v2)+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+12)];
    if (v9<0) or (v9>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v7,v9)] := Byte(46);
    begin D.Step(3640); goto B3640 end;
  B3492:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+12)] := 256;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Words[D.Check(Int64(v2)+11)] := v4;
    begin D.Step(3640); goto B3640 end;
  B3503:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(7)<32) and Odd(Cardinal(v2) shr (7 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3515); goto B3515 end else begin D.Step(3511); goto B3511 end;
  B3511:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+20)] := 6;
    begin D.Step(3515); goto B3515 end;
  B3515:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    v4 := LongInt(Int64(255) - (v3));
    D.Words[D.Check(Int64(v1)+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+11)] := 256;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := Ord(v7 < 1);
    if v8=0 then begin D.Step(3538); goto B3538 end else begin D.Step(3534); goto B3534 end;
  B3534:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3537;
    D.Enter(29,v1);
    Exit;
  B3537:
    D.ReturnFrame();
    Exit;
  B3538:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(46);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := Ord(((v6 and $7fffffff)<=$7f800000) and True and (RealValue(v6)>RealValue(1315859240)));
    v8 := Ord(((v6 and $7fffffff)<=$7f800000) and True and (RealValue(v6)<RealValue(1315859240)));
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(3566); goto B3566 end else begin D.Step(3562); goto B3562 end;
  B3562:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(3574); goto B3574 end;
  B3566:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Trunc(RealValue(v1));
    v3 := RealBits(v2);
    v4 := RealBits(RealValue(v1) - RealValue(v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(3574); goto B3574 end;
  B3574:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(3640); goto B3640 end else begin D.Step(3585); goto B3585 end;
  B3585:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := RealBits(RealValue(v1) * RealValue(1092616192));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(3605); goto B3605 end end else begin D.Step(3602); goto B3602 end;
  B3602:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 9);
    D.ResultWord(v2);
    begin D.Step(3605); goto B3605 end;
  B3605:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3611); goto B3611 end else begin D.Step(3608); goto B3608 end;
  B3608:
    D.Trap('TRAP 72');
    Exit;
  B3611:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(48) + (v7));
    D.Bytes[D.ByteIndex(v2,v6)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := RealBits(v10);
    v12 := RealBits(RealValue(v9) - RealValue(v11));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(3585); goto B3585 end else begin D.Step(3640); goto B3640 end;
  B3640:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)>RealValue(1065353216)));
    v4 := Ord(((v2 and $7fffffff)<=$7f800000) and True and (RealValue(v2)<RealValue(1065353216)));
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(3680); goto B3680 end else begin D.Step(3654); goto B3654 end;
  B3654:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := Ord(v4 < 1);
    if v5=0 then begin D.Step(3668); goto B3668 end else begin D.Step(3664); goto B3664 end;
  B3664:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3667;
    D.Enter(29,v1);
    Exit;
  B3667:
    D.ReturnFrame();
    Exit;
  B3668:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(48);
    begin D.Step(3769); goto B3769 end;
  B3680:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(3682); goto B3682 end;
  B3682:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if RealValue(1092616192)=0 then D.Trap('real division by zero');
    v2 := RealBits(RealValue(v1) / RealValue(1092616192));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) + (12));
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(((v6 and $7fffffff)<=$7f800000) and True and (RealValue(v6)>RealValue(1065353216)));
    v8 := Ord(((v6 and $7fffffff)<=$7f800000) and True and (RealValue(v6)<RealValue(1065353216)));
    v9 := Ord(v7 < v8);
    if v9=0 then begin D.Step(3682); goto B3682 end else begin D.Step(3707); goto B3707 end;
  B3707:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(3717); goto B3717 end else begin D.Step(3713); goto B3713 end;
  B3713:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 3716;
    D.Enter(29,v1);
    Exit;
  B3716:
    D.ReturnFrame();
    Exit;
  B3717:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3769); goto B3769 end else begin D.Step(3728); goto B3728 end;
  B3728:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := RealBits(RealValue(v1) * RealValue(1092616192));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := RealBits(v5);
    v7 := RealBits(RealValue(v4) - RealValue(v6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+12)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) + (v12));
    if (v13<0) or (v13>255) then D.Trap('range');
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(48) + (v14));
    D.Bytes[D.ByteIndex(v9,v13)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(D.Frame^+4)] := v17;
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := Ord(v17 > v18);
    if v19=0 then begin D.Step(3728); goto B3728 end else begin D.Step(3769); goto B3769 end;
  B3769:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(3819); goto B3819 end else begin D.Step(3776); goto B3776 end;
  B3776:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(6)<32) and Odd(Cardinal(v2) shr (6 and 31)));
    if v3=0 then begin D.Step(3819); goto B3819 end else begin D.Step(3783); goto B3783 end;
  B3783:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+19)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 < 1);
    if v6=0 then begin D.Step(3797); goto B3797 end else begin D.Step(3795); goto B3795 end;
  B3795:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(3797); goto B3797 end;
  B3797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(3819); goto B3819 end else begin D.Step(3803); goto B3803 end;
  B3803:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    if (v6<0) or (v6>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(48);
    begin D.Step(3797); goto B3797 end;
  B3819:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(3828); goto B3828 end else begin D.Step(3825); goto B3825 end;
  B3825:
    D.Trap('TRAP 72');
    Exit;
  B3828:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(3864); goto B3864 end else begin D.Step(3835); goto B3835 end;
  B3835:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=0 then begin D.Step(3853); goto B3853 end else begin D.Step(3842); goto B3842 end;
  B3842:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(45);
    D.ReturnFrame();
    Exit;
  B3853:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(43);
    D.ReturnFrame();
    Exit;
  B3864:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(4)<32) and Odd(Cardinal(v2) shr (4 and 31)));
    if v3=0 then begin D.Step(3900); goto B3900 end else begin D.Step(3871); goto B3871 end;
  B3871:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    if v3=0 then begin D.Step(3889); goto B3889 end else begin D.Step(3878); goto B3878 end;
  B3878:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(45);
    D.ReturnFrame();
    Exit;
  B3889:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(32);
    D.ReturnFrame();
    Exit;
  B3900:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(3917); goto B3917 end else begin D.Step(3903); goto B3903 end;
  B3903:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (12));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+12)];
    if (v6<0) or (v6>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(45);
    begin D.Step(3917); goto B3917 end;
  B3917:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B3918, B3950, B3953, B3965, B3975, B3981, B3988, B3991, B4003, B4013, B4019, B4022, B4036, B4042, B4052, B4065, B4075, B4082, B4095, B4102, B4106, B4139, B4145, B4152, B4168, B4176, B4180, B4193, B4203, B4228, B4251, B4254, B4257, B4260, B4285, B4292, B4304, B4314, B4323, B4338, B4348, B4396, B4399;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      3918: goto B3918;
      3950: goto B3950;
      3953: goto B3953;
      3965: goto B3965;
      3975: goto B3975;
      3981: goto B3981;
      3988: goto B3988;
      3991: goto B3991;
      4003: goto B4003;
      4013: goto B4013;
      4019: goto B4019;
      4022: goto B4022;
      4036: goto B4036;
      4042: goto B4042;
      4052: goto B4052;
      4065: goto B4065;
      4075: goto B4075;
      4082: goto B4082;
      4095: goto B4095;
      4102: goto B4102;
      4106: goto B4106;
      4139: goto B4139;
      4145: goto B4145;
      4152: goto B4152;
      4168: goto B4168;
      4176: goto B4176;
      4180: goto B4180;
      4193: goto B4193;
      4203: goto B4203;
      4228: goto B4228;
      4251: goto B4251;
      4254: goto B4254;
      4257: goto B4257;
      4260: goto B4260;
      4285: goto B4285;
      4292: goto B4292;
      4304: goto B4304;
      4314: goto B4314;
      4323: goto B4323;
      4338: goto B4338;
      4348: goto B4348;
      4396: goto B4396;
      4399: goto B4399;
    else D.Trap('invalid continuation') end;
  B3918:
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := Ord((Cardinal(31)<32) and Odd(Cardinal(v2) shr (31 and 31)));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    v7 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v8 := v6 and not (v7);
    D.Words[D.Check(Int64(v4)+18)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v9)+12)] := 0;
    v10 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v10)+11)] := 0;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+21)];
    v13 := Ord((Cardinal(1)<32) and Odd(Cardinal(v12) shr (1 and 31)));
    if v13=0 then begin D.Step(3981); goto B3981 end else begin D.Step(3950); goto B3950 end;
  B3950:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(3965); goto B3965 end else begin D.Step(3953); goto B3953 end;
  B3953:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(45);
    begin D.Step(3975); goto B3975 end;
  B3965:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(43);
    begin D.Step(3975); goto B3975 end;
  B3975:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4036); goto B4036 end;
  B3981:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(4)<32) and Odd(Cardinal(v2) shr (4 and 31)));
    if v3=0 then begin D.Step(4019); goto B4019 end else begin D.Step(3988); goto B3988 end;
  B3988:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4003); goto B4003 end else begin D.Step(3991); goto B3991 end;
  B3991:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(45);
    begin D.Step(4013); goto B4013 end;
  B4003:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(32);
    begin D.Step(4013); goto B4013 end;
  B4013:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(4036); goto B4036 end;
  B4019:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4036); goto B4036 end else begin D.Step(4022); goto B4022 end;
  B4022:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(45);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (11));
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(4036); goto B4036 end;
  B4036:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(4042); goto B4042 end;
  B4042:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1092616192)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1092616192)));
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(4065); goto B4065 end else begin D.Step(4052); goto B4052 end;
  B4052:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    if RealValue(1092616192)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v2) / RealValue(1092616192));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(4042); goto B4042 end;
  B4065:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1065353216)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1065353216)));
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(4095); goto B4095 end else begin D.Step(4075); goto B4075 end;
  B4075:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(50);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(4095); goto B4095 end else begin D.Step(4082); goto B4082 end;
  B4082:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := RealBits(RealValue(v2) * RealValue(1092616192));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(4065); goto B4065 end;
  B4095:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(50);
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(4106); goto B4106 end else begin D.Step(4102); goto B4102 end;
  B4102:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(4106); goto B4106 end;
  B4106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Trunc(RealValue(v1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := RealBits(v4);
    v6 := RealBits(RealValue(v3) - RealValue(v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+11)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(48) + (v11));
    D.Bytes[D.ByteIndex(v8,v10)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) + (11));
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+21)];
    v17 := Ord((Cardinal(7)<32) and Odd(Cardinal(v16) shr (7 and 31)));
    if v17=0 then begin D.Step(4168); goto B4168 end else begin D.Step(4139); goto B4139 end;
  B4139:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4168); goto B4168 end else begin D.Step(4145); goto B4145 end;
  B4145:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(4285); goto B4285 end else begin D.Step(4152); goto B4152 end;
  B4152:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(46);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (11));
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(4285); goto B4285 end;
  B4168:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(7)<32) and Odd(Cardinal(v2) shr (7 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4180); goto B4180 end else begin D.Step(4176); goto B4176 end;
  B4176:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+20)] := 6;
    begin D.Step(4180); goto B4180 end;
  B4180:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(255) - (v4));
    v6 := LongInt(Int64(v5) - (8));
    v7 := Ord(v2 > v6);
    if v7=0 then begin D.Step(4203); goto B4203 end else begin D.Step(4193); goto B4193 end;
  B4193:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := LongInt(Int64(255) - (v3));
    v5 := LongInt(Int64(v4) - (8));
    D.Words[D.Check(Int64(v1)+20)] := v5;
    begin D.Step(4203); goto B4203 end;
  B4203:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(46);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (11));
    Inc(D.Words[D.Check(v6)],1);
    D.Words[D.Check(D.Frame^+6)] := 1;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+20)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := Ord(v8 >= 1);
    if v9=0 then begin D.Step(4285); goto B4285 end else begin D.Step(4228); goto B4228 end;
  B4228:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := RealBits(RealValue(v1) * RealValue(1092616192));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := RealBits(v5);
    v7 := RealBits(RealValue(v4) - RealValue(v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v8 >= 0);
    if v9=0 then begin D.ResultWord(0); begin D.Step(4254); goto B4254 end end else begin D.Step(4251); goto B4251 end;
  B4251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 9);
    D.ResultWord(v2);
    begin D.Step(4254); goto B4254 end;
  B4254:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4260); goto B4260 end else begin D.Step(4257); goto B4257 end;
  B4257:
    D.Trap('TRAP 72');
    Exit;
  B4260:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(48) + (v5));
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (11));
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(4228); goto B4228 end else begin D.Step(4285); goto B4285 end;
  B4285:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(5)<32) and Odd(Cardinal(v2) shr (5 and 31)));
    if v3=0 then begin D.Step(4304); goto B4304 end else begin D.Step(4292); goto B4292 end;
  B4292:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(69);
    begin D.Step(4314); goto B4314 end;
  B4304:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(101);
    begin D.Step(4314); goto B4314 end;
  B4314:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(4338); goto B4338 end else begin D.Step(4323); goto B4323 end;
  B4323:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(45);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Abs(v5);
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(4348); goto B4348 end;
  B4338:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    if (v4<0) or (v4>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(43);
    begin D.Step(4348); goto B4348 end;
  B4348:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := KronosDivide(v7,10,kdDiv);
    v9 := LongInt(Int64(48) + (v8));
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) + (11));
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+11)];
    if (v15<0) or (v15>255) then D.Trap('range');
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := KronosDivide(v16,10,kdMod);
    v18 := LongInt(Int64(48) + (v17));
    D.Bytes[D.ByteIndex(v13,v15)] := Byte(v18);
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := LongInt(Int64(v19) + (11));
    Inc(D.Words[D.Check(v20)],1);
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+11)];
    v23 := Ord(v22 > 256);
    if v23=0 then begin D.Step(4399); goto B4399 end else begin D.Step(4396); goto B4396 end;
  B4396:
    D.Trap('TRAP 72');
    Exit;
  B4399:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B4400, B4415, B4425, B4438, B4448, B4455, B4468, B4476, B4485, B4491, B4496, B4498, B4505, B4506, B4519, B4527, B4532, B4547, B4553, B4568, B4572;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4400: goto B4400;
      4415: goto B4415;
      4425: goto B4425;
      4438: goto B4438;
      4448: goto B4448;
      4455: goto B4455;
      4468: goto B4468;
      4476: goto B4476;
      4485: goto B4485;
      4491: goto B4491;
      4496: goto B4496;
      4498: goto B4498;
      4505: goto B4505;
      4506: goto B4506;
      4519: goto B4519;
      4527: goto B4527;
      4532: goto B4532;
      4547: goto B4547;
      4553: goto B4553;
      4568: goto B4568;
      4572: goto B4572;
    else D.Trap('invalid continuation') end;
  B4400:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+18)];
    v3 := RealBits(Abs(RealValue(v2)));
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(((v4 and $7fffffff)<=$7f800000) and True and (RealValue(v4)>RealValue(0)));
    v6 := Ord(((v4 and $7fffffff)<=$7f800000) and True and (RealValue(v4)<RealValue(0)));
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(4468); goto B4468 end else begin D.Step(4415); goto B4415 end;
  B4415:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1092616192)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1092616192)));
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(4438); goto B4438 end else begin D.Step(4425); goto B4425 end;
  B4425:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if RealValue(1092616192)=0 then D.Trap('real division by zero');
    v3 := RealBits(RealValue(v2) / RealValue(1092616192));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(4415); goto B4415 end;
  B4438:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1065353216)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1065353216)));
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(4468); goto B4468 end else begin D.Step(4448); goto B4448 end;
  B4448:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(40);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(4468); goto B4468 end else begin D.Step(4455); goto B4455 end;
  B4455:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := RealBits(RealValue(v2) * RealValue(1092616192));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(4438); goto B4438 end;
  B4468:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(7)<32) and Odd(Cardinal(v2) shr (7 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4485); goto B4485 end else begin D.Step(4476); goto B4476 end;
  B4476:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+20)] := 6;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Check(Int64(v2)+21);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 7);
    begin D.Step(4485); goto B4485 end;
  B4485:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(4);
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(4496); goto B4496 end end else begin D.Step(4491); goto B4491 end;
  B4491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(4496); goto B4496 end;
  B4496:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4506); goto B4506 end else begin D.Step(4498); goto B4498 end;
  B4498:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+20);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    PC := 4505;
    D.Enter(36,v3);
    Exit;
  B4505:
    D.ReturnFrame();
    Exit;
  B4506:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+20)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v1)+20)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    PC := 4519;
    D.Enter(35,v7);
    Exit;
  B4519:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(4572); goto B4572 end else begin D.Step(4527); goto B4527 end;
  B4527:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    if v2=0 then begin D.Step(4572); goto B4572 end else begin D.Step(4532); goto B4532 end;
  B4532:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v5)];
    v7 := Ord(v6 = 48);
    if v7=0 then begin D.Step(4553); goto B4553 end else begin D.Step(4547); goto B4547 end;
  B4547:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(4532); goto B4532 end;
  B4553:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v5)];
    v7 := Ord(v6 = 46);
    if v7=0 then begin D.Step(4572); goto B4572 end else begin D.Step(4568); goto B4568 end;
  B4568:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(4572); goto B4572 end;
  B4572:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4573, B4580, B4596;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      4573: goto B4573;
      4580: goto B4580;
      4596: goto B4596;
    else D.Trap('invalid continuation') end;
  B4573:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(4596); goto B4596 end else begin D.Step(4580); goto B4580 end;
  B4580:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Words[D.Check(Int64(v1)+16)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (14));
    Inc(D.Words[D.Check(v10)],1);
    D.ReturnFrame();
    Exit;
  B4596:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+16)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4601, B4610, B4616;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4601: goto B4601;
      4610: goto B4610;
      4616: goto B4616;
    else D.Trap('invalid continuation') end;
  B4601:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    v4 := D.Words[D.Check(Int64(v3)+21)];
    v5 := Ord((Cardinal(7)<32) and Odd(Cardinal(v4) shr (7 and 31)));
    if v5=0 then begin D.Step(4616); goto B4616 end else begin D.Step(4610); goto B4610 end;
  B4610:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+20)] := v3;
    D.ReturnFrame();
    Exit;
  B4616:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Check(Int64(v2)+21);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 6);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+19)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4628, B4651, B4664, B4667, B4675, B4683, B4691, B4699, B4707, B4715, B4723, B4732, B4746, B4753, B4765, B4769, B4778, B4787, B4796, B4802, B4811, B4820, B4836, B4838, B4842, B4852, B4853, B4863, B4872, B4894, B4899, B4902;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      4628: goto B4628;
      4651: goto B4651;
      4664: goto B4664;
      4667: goto B4667;
      4675: goto B4675;
      4683: goto B4683;
      4691: goto B4691;
      4699: goto B4699;
      4707: goto B4707;
      4715: goto B4715;
      4723: goto B4723;
      4732: goto B4732;
      4746: goto B4746;
      4753: goto B4753;
      4765: goto B4765;
      4769: goto B4769;
      4778: goto B4778;
      4787: goto B4787;
      4796: goto B4796;
      4802: goto B4802;
      4811: goto B4811;
      4820: goto B4820;
      4836: goto B4836;
      4838: goto B4838;
      4842: goto B4842;
      4852: goto B4852;
      4853: goto B4853;
      4863: goto B4863;
      4872: goto B4872;
      4894: goto B4894;
      4899: goto B4899;
      4902: goto B4902;
    else D.Trap('invalid continuation') end;
  B4628:
    D.Reserve(3);
    v1 := D.Pool()+26;
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(v2)];
    D.Words[D.Check(Int64(v3)+19)] := 0;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    D.Words[D.Check(Int64(v5)+20)] := 0;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    D.Words[D.Check(Int64(v7)+21)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(4651); goto B4651 end;
  B4651:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := LongInt(Int64(v3) - (32));
    v5 := Ord((v4>=0) and (v4<=92));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(4852); goto B4852 end else begin D.Step(4664); goto B4664 end;
  B4664:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4667:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Check(Int64(v2)+21);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 3);
    begin D.Step(4863); goto B4863 end;
  B4675:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Check(Int64(v2)+21);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 1);
    begin D.Step(4863); goto B4863 end;
  B4683:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Check(Int64(v2)+21);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 2);
    begin D.Step(4863); goto B4863 end;
  B4691:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Check(Int64(v2)+21);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 4);
    begin D.Step(4863); goto B4863 end;
  B4699:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Check(Int64(v2)+21);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 0);
    begin D.Step(4863); goto B4863 end;
  B4707:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Check(Int64(v2)+21);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 7);
    begin D.Step(4863); goto B4863 end;
  B4715:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Check(Int64(v2)+21);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 8);
    begin D.Step(4863); goto B4863 end;
  B4723:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+15)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(4863); goto B4863 end else begin D.Step(4732); goto B4732 end;
  B4732:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    if (v6<0) or (v6>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v3)+(v6))];
    v11 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v10);
    PC := 4746;
    D.Enter(40,v11);
    Exit;
  B4746:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := LongInt(Int64(v2) + (15));
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(4863); goto B4863 end;
  B4753:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := LongInt(Int64(v3) - (48));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    PC := 4765;
    D.Enter(38,v6);
    Exit;
  B4765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4802); goto B4802 end else begin D.Step(4769); goto B4769 end;
  B4769:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(48 <= v3);
    if v4=0 then begin D.Step(4802); goto B4802 end else begin D.Step(4778); goto B4778 end;
  B4778:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(4802); goto B4802 end else begin D.Step(4787); goto B4787 end;
  B4787:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+21)];
    v4 := Ord((Cardinal(7)<32) and Odd(Cardinal(v3) shr (7 and 31)));
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(4802); goto B4802 end else begin D.Step(4796); goto B4796 end;
  B4796:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Check(Int64(v2)+21);
    v4 := D.Check(v3);
    D.Words[v4] := D.Words[v4] or (1 shl 2);
    begin D.Step(4802); goto B4802 end;
  B4802:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(48 <= v3);
    if v4=0 then begin D.Step(4838); goto B4838 end else begin D.Step(4811); goto B4811 end;
  B4811:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+16)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(4838); goto B4838 end else begin D.Step(4820); goto B4820 end;
  B4820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := LongInt(Int64(v2) + (v5));
    v7 := LongInt(Int64(v6) - (48));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(v8)];
    PC := 4836;
    D.Enter(38,v9);
    Exit;
  B4836:
    begin D.Step(4802); goto B4802 end;
  B4838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 4842;
    D.Enter(40,v2);
    Exit;
  B4842:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+14)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v2)+14)] := v6;
    begin D.Step(4863); goto B4863 end;
  B4852:
    v1 := D.Argument();
    begin D.Step(4853); goto B4853 end;
  B4853:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    D.Words[D.Check(Int64(v2)+17)] := v5;
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(4863); goto B4863 end;
  B4863:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+14)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v3 <= v6);
    if v7=0 then begin D.Step(4894); goto B4894 end else begin D.Step(4872); goto B4872 end;
  B4872:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(v3)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    v8 := D.Words[D.Check(Int64(v7)+14)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    if (v8<0) or (v8>v11) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v5,v8)];
    D.Words[D.Check(Int64(v2)+16)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(v13)];
    v15 := LongInt(Int64(v14) + (14));
    Inc(D.Words[D.Check(v15)],1);
    begin D.Step(4899); goto B4899 end;
  B4894:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+16)] := 0;
    begin D.Step(4899); goto B4899 end;
  B4899:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(4651); goto B4651 end else begin D.Step(4902); goto B4902 end;
  B4902:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4903, B4912, B4920, B4941, B4945, B4977, B4983, B4991, B5012, B5016, B5039;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      4903: goto B4903;
      4912: goto B4912;
      4920: goto B4920;
      4941: goto B4941;
      4945: goto B4945;
      4977: goto B4977;
      4983: goto B4983;
      4991: goto B4991;
      5012: goto B5012;
      5016: goto B5016;
      5039: goto B5039;
    else D.Trap('invalid continuation') end;
  B4903:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(4977); goto B4977 end else begin D.Step(4912); goto B4912 end;
  B4912:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v3 >= 127);
    if v4=0 then begin D.Step(4945); goto B4945 end else begin D.Step(4920); goto B4920 end;
  B4920:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Bytes[D.ByteIndex(v3,127)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(v11)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(127);
    D.ResultWord(127);
    PC := 4941;
    D.Enter(27,v12);
    Exit;
  B4941:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+13)] := 0;
    begin D.Step(4945); goto B4945 end;
  B4945:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    if (v6<0) or (v6>127) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    if (v12<0) or (v12>255) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v9,v12)];
    D.Bytes[D.ByteIndex(v3,v6)] := Byte(v13);
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(v14)];
    v16 := LongInt(Int64(v15) + (13));
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(v17)];
    v19 := LongInt(Int64(v18) + (12));
    Inc(D.Words[D.Check(v19)],1);
    begin D.Step(4903); goto B4903 end;
  B4977:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(5039); goto B5039 end else begin D.Step(4983); goto B4983 end;
  B4983:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v3 >= 127);
    if v4=0 then begin D.Step(5016); goto B5016 end else begin D.Step(4991); goto B4991 end;
  B4991:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Bytes[D.ByteIndex(v3,127)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(v11)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(127);
    D.ResultWord(127);
    PC := 5012;
    D.Enter(27,v12);
    Exit;
  B5012:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+13)] := 0;
    begin D.Step(5016); goto B5016 end;
  B5016:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    if (v6<0) or (v6>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v6)] := Byte(32);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := LongInt(Int64(v8) + (13));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) + (4));
    Dec(D.Words[D.Check(v11)],1);
    begin D.Step(4977); goto B4977 end;
  B5039:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B5040, B5046, B5054, B5075, B5079, B5102, B5111, B5119, B5140, B5144, B5176;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      5040: goto B5040;
      5046: goto B5046;
      5054: goto B5054;
      5075: goto B5075;
      5079: goto B5079;
      5102: goto B5102;
      5111: goto B5111;
      5119: goto B5119;
      5140: goto B5140;
      5144: goto B5144;
      5176: goto B5176;
    else D.Trap('invalid continuation') end;
  B5040:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(5102); goto B5102 end else begin D.Step(5046); goto B5046 end;
  B5046:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v3 >= 127);
    if v4=0 then begin D.Step(5079); goto B5079 end else begin D.Step(5054); goto B5054 end;
  B5054:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Bytes[D.ByteIndex(v3,127)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(v11)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(127);
    D.ResultWord(127);
    PC := 5075;
    D.Enter(27,v12);
    Exit;
  B5075:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+13)] := 0;
    begin D.Step(5079); goto B5079 end;
  B5079:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    if (v6<0) or (v6>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v6)] := Byte(32);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := LongInt(Int64(v8) + (13));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) + (4));
    Dec(D.Words[D.Check(v11)],1);
    begin D.Step(5040); goto B5040 end;
  B5102:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(5176); goto B5176 end else begin D.Step(5111); goto B5111 end;
  B5111:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v3 >= 127);
    if v4=0 then begin D.Step(5144); goto B5144 end else begin D.Step(5119); goto B5119 end;
  B5119:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Bytes[D.ByteIndex(v3,127)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(v11)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(127);
    D.ResultWord(127);
    PC := 5140;
    D.Enter(27,v12);
    Exit;
  B5140:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+13)] := 0;
    begin D.Step(5144); goto B5144 end;
  B5144:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    if (v6<0) or (v6>127) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    if (v12<0) or (v12>255) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v9,v12)];
    D.Bytes[D.ByteIndex(v3,v6)] := Byte(v13);
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(v14)];
    v16 := LongInt(Int64(v15) + (13));
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(v17)];
    v19 := LongInt(Int64(v18) + (12));
    Inc(D.Words[D.Check(v19)],1);
    begin D.Step(5102); goto B5102 end;
  B5176:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B5177, B5190, B5196, B5204, B5225, B5229, B5252, B5261, B5269, B5290, B5294, B5326, B5331, B5339, B5360, B5364, B5386;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      5177: goto B5177;
      5190: goto B5190;
      5196: goto B5196;
      5204: goto B5204;
      5225: goto B5225;
      5229: goto B5229;
      5252: goto B5252;
      5261: goto B5261;
      5269: goto B5269;
      5290: goto B5290;
      5294: goto B5294;
      5326: goto B5326;
      5331: goto B5331;
      5339: goto B5339;
      5360: goto B5360;
      5364: goto B5364;
      5386: goto B5386;
    else D.Trap('invalid continuation') end;
  B5177:
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(Int64(v4)+4)] := v8;
    begin D.Step(5190); goto B5190 end;
  B5190:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(5252); goto B5252 end else begin D.Step(5196); goto B5196 end;
  B5196:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v3 >= 127);
    if v4=0 then begin D.Step(5229); goto B5229 end else begin D.Step(5204); goto B5204 end;
  B5204:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Bytes[D.ByteIndex(v3,127)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(v11)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(127);
    D.ResultWord(127);
    PC := 5225;
    D.Enter(27,v12);
    Exit;
  B5225:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+13)] := 0;
    begin D.Step(5229); goto B5229 end;
  B5229:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    if (v6<0) or (v6>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v6)] := Byte(32);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := LongInt(Int64(v8) + (13));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) + (4));
    Dec(D.Words[D.Check(v11)],1);
    begin D.Step(5190); goto B5190 end;
  B5252:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := Ord(v3 < v6);
    if v7=0 then begin D.Step(5326); goto B5326 end else begin D.Step(5261); goto B5261 end;
  B5261:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v3 >= 127);
    if v4=0 then begin D.Step(5294); goto B5294 end else begin D.Step(5269); goto B5269 end;
  B5269:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Bytes[D.ByteIndex(v3,127)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(v11)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(127);
    D.ResultWord(127);
    PC := 5290;
    D.Enter(27,v12);
    Exit;
  B5290:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+13)] := 0;
    begin D.Step(5294); goto B5294 end;
  B5294:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    if (v6<0) or (v6>127) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(Int64(v11)+12)];
    if (v12<0) or (v12>255) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v9,v12)];
    D.Bytes[D.ByteIndex(v3,v6)] := Byte(v13);
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(v14)];
    v16 := LongInt(Int64(v15) + (13));
    Inc(D.Words[D.Check(v16)],1);
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(v17)];
    v19 := LongInt(Int64(v18) + (12));
    Inc(D.Words[D.Check(v19)],1);
    begin D.Step(5252); goto B5252 end;
  B5326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(5386); goto B5386 end else begin D.Step(5331); goto B5331 end;
  B5331:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    v4 := Ord(v3 >= 127);
    if v4=0 then begin D.Step(5364); goto B5364 end else begin D.Step(5339); goto B5339 end;
  B5339:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    D.Bytes[D.ByteIndex(v3,127)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(v10)];
    v12 := D.Words[D.Check(v11)];
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(127);
    D.ResultWord(127);
    PC := 5360;
    D.Enter(27,v12);
    Exit;
  B5360:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    D.Words[D.Check(Int64(v2)+13)] := 0;
    begin D.Step(5364); goto B5364 end;
  B5364:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    if (v6<0) or (v6>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v6)] := Byte(32);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := LongInt(Int64(v8) + (13));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v10)],1);
    begin D.Step(5326); goto B5326 end;
  B5386:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B5387, B5395, B5402, B5419, B5421, B5429, B5437, B5447, B5452, B5464, B5467, B5470, B5472, B5476, B5478, B5481, B5483, B5487, B5489, B5492, B5494, B5498, B5500, B5503, B5505, B5509, B5511, B5514, B5516, B5531, B5539, B5542, B5545, B5547, B5553, B5554, B5560, B5568, B5571, B5577, B5580, B5587, B5599, B5601, B5608, B5610, B5612, B5619, B5621, B5623, B5625;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5387: goto B5387;
      5395: goto B5395;
      5402: goto B5402;
      5419: goto B5419;
      5421: goto B5421;
      5429: goto B5429;
      5437: goto B5437;
      5447: goto B5447;
      5452: goto B5452;
      5464: goto B5464;
      5467: goto B5467;
      5470: goto B5470;
      5472: goto B5472;
      5476: goto B5476;
      5478: goto B5478;
      5481: goto B5481;
      5483: goto B5483;
      5487: goto B5487;
      5489: goto B5489;
      5492: goto B5492;
      5494: goto B5494;
      5498: goto B5498;
      5500: goto B5500;
      5503: goto B5503;
      5505: goto B5505;
      5509: goto B5509;
      5511: goto B5511;
      5514: goto B5514;
      5516: goto B5516;
      5531: goto B5531;
      5539: goto B5539;
      5542: goto B5542;
      5545: goto B5545;
      5547: goto B5547;
      5553: goto B5553;
      5554: goto B5554;
      5560: goto B5560;
      5568: goto B5568;
      5571: goto B5571;
      5577: goto B5577;
      5580: goto B5580;
      5587: goto B5587;
      5599: goto B5599;
      5601: goto B5601;
      5608: goto B5608;
      5610: goto B5610;
      5612: goto B5612;
      5619: goto B5619;
      5621: goto B5621;
      5623: goto B5623;
      5625: goto B5625;
    else D.Trap('invalid continuation') end;
  B5387:
    D.Reserve(2);
    v1 := D.Pool()+119;
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 5395;
    D.Enter(41,D.Frame^);
    Exit;
  B5395:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(5419); goto B5419 end else begin D.Step(5402); goto B5402 end;
  B5402:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    if (v5<0) or (v5>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v1)+18)] := v8;
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (15));
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(5421); goto B5421 end;
  B5419:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5421:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2 >= 65);
    if v3=0 then begin D.Step(5447); goto B5447 end else begin D.Step(5429); goto B5429 end;
  B5429:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := Ord(v2 <= 90);
    if v3=0 then begin D.Step(5447); goto B5447 end else begin D.Step(5437); goto B5437 end;
  B5437:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    v4 := D.Check(Int64(v3)+32);
    D.Words[D.Check(Int64(v1)+17)] := v4;
    begin D.Step(5452); goto B5452 end;
  B5447:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Check(Int64(v1)+21);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 5);
    begin D.Step(5452); goto B5452 end;
  B5452:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+17)];
    v3 := LongInt(Int64(v2) - (98));
    v4 := Ord((v3>=0) and (v3<=25));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(5553); goto B5553 end else begin D.Step(5464); goto B5464 end;
  B5464:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5467:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5470;
    D.Enter(30,v1);
    Exit;
  B5470:
    begin D.Step(5560); goto B5560 end;
  B5472:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(4);
    PC := 5476;
    D.Enter(31,v1);
    Exit;
  B5476:
    begin D.Step(5560); goto B5560 end;
  B5478:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5481;
    D.Enter(35,v1);
    Exit;
  B5481:
    begin D.Step(5560); goto B5560 end;
  B5483:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(4);
    PC := 5487;
    D.Enter(31,v1);
    Exit;
  B5487:
    begin D.Step(5560); goto B5560 end;
  B5489:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5492;
    D.Enter(36,v1);
    Exit;
  B5492:
    begin D.Step(5560); goto B5560 end;
  B5494:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    PC := 5498;
    D.Enter(31,v1);
    Exit;
  B5498:
    begin D.Step(5560); goto B5560 end;
  B5500:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5503;
    D.Enter(37,v1);
    Exit;
  B5503:
    begin D.Step(5560); goto B5560 end;
  B5505:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    PC := 5509;
    D.Enter(31,v1);
    Exit;
  B5509:
    begin D.Step(5560); goto B5560 end;
  B5511:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5514;
    D.Enter(32,v1);
    Exit;
  B5514:
    begin D.Step(5560); goto B5560 end;
  B5516:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+11)] := 1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+12)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+18)];
    D.Bytes[D.ByteIndex(v4,0)] := Byte(v6);
    begin D.Step(5560); goto B5560 end;
  B5531:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 = 125);
    if v3=0 then begin D.Step(5547); goto B5547 end else begin D.Step(5539); goto B5539 end;
  B5539:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5542;
    D.Enter(38,v1);
    Exit;
  B5542:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5545;
    D.Enter(33,v1);
    Exit;
  B5545:
    begin D.Step(5560); goto B5560 end;
  B5547:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    Dec(D.Words[D.Check(v2)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5553:
    v1 := D.Argument();
    begin D.Step(5554); goto B5554 end;
  B5554:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (15));
    Dec(D.Words[D.Check(v2)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5560:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 > 256);
    if v3=0 then begin D.Step(5571); goto B5571 end else begin D.Step(5568); goto B5568 end;
  B5568:
    D.Trap('TRAP 72');
    Exit;
  B5571:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(5580); goto B5580 end else begin D.Step(5577); goto B5577 end;
  B5577:
    D.Trap('TRAP 72');
    Exit;
  B5580:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(6)<32) and Odd(Cardinal(v2) shr (6 and 31)));
    if v3=0 then begin D.Step(5599); goto B5599 end else begin D.Step(5587); goto B5587 end;
  B5587:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+12)];
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    begin D.Step(5601); goto B5601 end;
  B5599:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(5601); goto B5601 end;
  B5601:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(5612); goto B5612 end else begin D.Step(5608); goto B5608 end;
  B5608:
    PC := 5610;
    D.Enter(42,D.Frame^);
    Exit;
  B5610:
    begin D.Step(5625); goto B5625 end;
  B5612:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord((Cardinal(8)<32) and Odd(Cardinal(v2) shr (8 and 31)));
    if v3=0 then begin D.Step(5623); goto B5623 end else begin D.Step(5619); goto B5619 end;
  B5619:
    PC := 5621;
    D.Enter(44,D.Frame^);
    Exit;
  B5621:
    begin D.Step(5625); goto B5625 end;
  B5623:
    PC := 5625;
    D.Enter(43,D.Frame^);
    Exit;
  B5625:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B5627, B5638, B5640, B5661;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5627: goto B5627;
      5638: goto B5638;
      5640: goto B5640;
      5661: goto B5661;
    else D.Trap('invalid continuation') end;
  B5627:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    PC := 5638;
    D.Enter(39,v5);
    Exit;
  B5638:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5661); goto B5661 end else begin D.Step(5640); goto B5640 end;
  B5640:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+14)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    if (v10<0) or (v10>v12) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v7,v10)];
    D.Words[D.Check(Int64(v5)+16)] := v13;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B5661:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B5663, B5683, B5684, B5697, B5704, B5709, B5721, B5724, B5730, B5745, B5747, B5754, B5769, B5776, B5781, B5788, B5793, B5800, B5805, B5812, B5818, B5823, B5829, B5840, B5856, B5868, B5873, B5880, B5885, B5897, B5900, B5906, B5920, B5922, B5927, B5932, B5934, B5947, B5949, B5951, B5953, B5966, B5972, B5986, B5988, B6004, B6016, B6019, B6025, B6040;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5663: goto B5663;
      5683: goto B5683;
      5684: goto B5684;
      5697: goto B5697;
      5704: goto B5704;
      5709: goto B5709;
      5721: goto B5721;
      5724: goto B5724;
      5730: goto B5730;
      5745: goto B5745;
      5747: goto B5747;
      5754: goto B5754;
      5769: goto B5769;
      5776: goto B5776;
      5781: goto B5781;
      5788: goto B5788;
      5793: goto B5793;
      5800: goto B5800;
      5805: goto B5805;
      5812: goto B5812;
      5818: goto B5818;
      5823: goto B5823;
      5829: goto B5829;
      5840: goto B5840;
      5856: goto B5856;
      5868: goto B5868;
      5873: goto B5873;
      5880: goto B5880;
      5885: goto B5885;
      5897: goto B5897;
      5900: goto B5900;
      5906: goto B5906;
      5920: goto B5920;
      5922: goto B5922;
      5927: goto B5927;
      5932: goto B5932;
      5934: goto B5934;
      5947: goto B5947;
      5949: goto B5949;
      5951: goto B5951;
      5953: goto B5953;
      5966: goto B5966;
      5972: goto B5972;
      5986: goto B5986;
      5988: goto B5988;
      6004: goto B6004;
      6016: goto B6016;
      6019: goto B6019;
      6025: goto B6025;
      6040: goto B6040;
    else D.Trap('invalid continuation') end;
  B5663:
    D.SaveValues();
    D.Reserve(12);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(5684); goto B5684 end else begin D.Step(5683); goto B5683 end;
  B5683:
    D.ReturnFrame();
    Exit;
  B5684:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Check(D.Frame^+16)] := v3;
    D.Words[D.Check(D.Frame^+14)] := 1;
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(5697); goto B5697 end;
  B5697:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 92);
    if v2=0 then begin D.Step(5873); goto B5873 end else begin D.Step(5704); goto B5704 end;
  B5704:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5721); goto B5721 end else begin D.Step(5709); goto B5709 end;
  B5709:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(5724); goto B5724 end;
  B5721:
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(5724); goto B5724 end;
  B5724:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 126);
    if v2=0 then begin D.Step(5747); goto B5747 end else begin D.Step(5730); goto B5730 end;
  B5730:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(127);
    D.ResultWord(v5);
    PC := 5745;
    D.Enter(27,v6);
    Exit;
  B5745:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(5747); goto B5747 end;
  B5747:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 110);
    if v2=0 then begin D.Step(5769); goto B5769 end else begin D.Step(5754); goto B5754 end;
  B5754:
    D.Words[D.Check(D.Frame^+16)] := 10;
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(13);
    v3 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(5840); goto B5840 end;
  B5769:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 114);
    if v2=0 then begin D.Step(5781); goto B5781 end else begin D.Step(5776); goto B5776 end;
  B5776:
    D.Words[D.Check(D.Frame^+16)] := 13;
    begin D.Step(5840); goto B5840 end;
  B5781:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 108);
    if v2=0 then begin D.Step(5793); goto B5793 end else begin D.Step(5788); goto B5788 end;
  B5788:
    D.Words[D.Check(D.Frame^+16)] := 10;
    begin D.Step(5840); goto B5840 end;
  B5793:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 103);
    if v2=0 then begin D.Step(5805); goto B5805 end else begin D.Step(5800); goto B5800 end;
  B5800:
    D.Words[D.Check(D.Frame^+16)] := 7;
    begin D.Step(5840); goto B5840 end;
  B5805:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 92);
    if v2=0 then begin D.Step(5818); goto B5818 end else begin D.Step(5812); goto B5812 end;
  B5812:
    D.Words[D.Check(D.Frame^+16)] := 92;
    begin D.Step(5840); goto B5840 end;
  B5818:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5829); goto B5829 end else begin D.Step(5823); goto B5823 end;
  B5823:
    D.Words[D.Check(D.Frame^+16)] := 92;
    begin D.Step(5840); goto B5840 end;
  B5829:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(92);
    v3 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(5840); goto B5840 end;
  B5840:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(5868); goto B5868 end else begin D.Step(5856); goto B5856 end;
  B5856:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(6019); goto B6019 end;
  B5868:
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(6019); goto B6019 end;
  B5873:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 37);
    if v2=0 then begin D.Step(5966); goto B5966 end else begin D.Step(5880); goto B5880 end;
  B5880:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(5897); goto B5897 end else begin D.Step(5885); goto B5885 end;
  B5885:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(5900); goto B5900 end;
  B5897:
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(5900); goto B5900 end;
  B5900:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 127);
    if v2=0 then begin D.Step(5922); goto B5922 end else begin D.Step(5906); goto B5906 end;
  B5906:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,127)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(127);
    D.ResultWord(127);
    PC := 5920;
    D.Enter(27,v4);
    Exit;
  B5920:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(5922); goto B5922 end;
  B5922:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5932); goto B5932 end end else begin D.Step(5927); goto B5927 end;
  B5927:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 = 37);
    D.ResultWord(v2);
    begin D.Step(5932); goto B5932 end;
  B5932:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5949); goto B5949 end else begin D.Step(5934); goto B5934 end;
  B5934:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(37);
    v3 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v3)],1);
    PC := 5947;
    D.Enter(38,D.Frame^);
    Exit;
  B5947:
    begin D.Step(6019); goto B6019 end;
  B5949:
    PC := 5951;
    D.Enter(45,D.Frame^);
    Exit;
  B5951:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6019); goto B6019 end else begin D.Step(5953); goto B5953 end;
  B5953:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(37);
    v3 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(6019); goto B6019 end;
  B5966:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 >= 127);
    if v2=0 then begin D.Step(5988); goto B5988 end else begin D.Step(5972); goto B5972 end;
  B5972:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,127)] := Byte(0);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(127);
    D.ResultWord(127);
    PC := 5986;
    D.Enter(27,v4);
    Exit;
  B5986:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(5988); goto B5988 end;
  B5988:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(6016); goto B6016 end else begin D.Step(6004); goto B6004 end;
  B6004:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(6019); goto B6019 end;
  B6016:
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(6019); goto B6019 end;
  B6019:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(5697); goto B5697 end else begin D.Step(6025); goto B6025 end;
  B6025:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(127);
    D.ResultWord(v5);
    PC := 6040;
    D.Enter(27,v6);
    Exit;
  B6040:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B6041, B6054;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6041: goto B6041;
      6054: goto B6054;
    else D.Trap('invalid continuation') end;
  B6041:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 6054;
    D.Enter(28,v9);
    Exit;
  B6054:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B6055, B6072, B6078, B6089, B6107, B6111, B6126, B6128, B6132, B6135, B6145, B6148, B6173, B6177, B6204, B6208, B6239, B6243, B6246, B6249, B6255, B6260, B6263, B6266, B6271, B6274, B6277, B6283, B6288, B6291, B6294, B6299, B6302, B6305, B6309, B6319, B6321, B6324, B6328, B6331, B6341, B6343, B6356, B6358, B6368, B6369, B6370, B6382, B6384, B6394;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      6055: goto B6055;
      6072: goto B6072;
      6078: goto B6078;
      6089: goto B6089;
      6107: goto B6107;
      6111: goto B6111;
      6126: goto B6126;
      6128: goto B6128;
      6132: goto B6132;
      6135: goto B6135;
      6145: goto B6145;
      6148: goto B6148;
      6173: goto B6173;
      6177: goto B6177;
      6204: goto B6204;
      6208: goto B6208;
      6239: goto B6239;
      6243: goto B6243;
      6246: goto B6246;
      6249: goto B6249;
      6255: goto B6255;
      6260: goto B6260;
      6263: goto B6263;
      6266: goto B6266;
      6271: goto B6271;
      6274: goto B6274;
      6277: goto B6277;
      6283: goto B6283;
      6288: goto B6288;
      6291: goto B6291;
      6294: goto B6294;
      6299: goto B6299;
      6302: goto B6302;
      6305: goto B6305;
      6309: goto B6309;
      6319: goto B6319;
      6321: goto B6321;
      6324: goto B6324;
      6328: goto B6328;
      6331: goto B6331;
      6341: goto B6341;
      6343: goto B6343;
      6356: goto B6356;
      6358: goto B6358;
      6368: goto B6368;
      6369: goto B6369;
      6370: goto B6370;
      6382: goto B6382;
      6384: goto B6384;
      6394: goto B6394;
    else D.Trap('invalid continuation') end;
  B6055:
    D.Reserve(7);
    v1 := D.Pool()+174;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Pool()+145;
    v3 := -(1);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(43);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 6072;
    D.Enter(46,v4);
    Exit;
  B6072:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(6078); goto B6078 end;
  B6078:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (16777215);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    if v3=0 then begin D.Step(6111); goto B6111 end else begin D.Step(6089); goto B6089 end;
  B6089:
    v1 := D.Pool()+156;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(RolDWord(Cardinal(v4),30 and 31));
    v6 := D.Ports[Word(v5)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6107;
    D.Enter(46,v7);
    Exit;
  B6107:
    D.Release(2);
    begin D.Step(6128); goto B6128 end;
  B6111:
    v1 := D.Pool()+160;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6126;
    D.Enter(46,v6);
    Exit;
  B6126:
    D.Release(2);
    begin D.Step(6128); goto B6128 end;
  B6128:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(6132); goto B6132 end;
  B6132:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6135;
    D.Enter(22,v1);
    Exit;
  B6135:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := LongInt(Int64(v1) - (10));
    v3 := Ord((v2>=0) and (v2<=92));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(6369); goto B6369 end else begin D.Step(6145); goto B6145 end;
  B6145:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6148:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := v2 and not (15);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := v4 and (15);
    v6 := v3 or (v5);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Pool()+163;
    v9 := D.Reserve(0);
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v10);
    v11 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v8);
    D.ResultWord(2);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 6173;
    D.Enter(46,v11);
    Exit;
  B6173:
    D.Release(1);
    begin D.Step(6132); goto B6132 end;
  B6177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := v2 and not (15);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) - (7));
    v6 := v5 and (15);
    v7 := v3 or (v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Pool()+164;
    v10 := D.Reserve(0);
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v11);
    v12 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v9);
    D.ResultWord(2);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 6204;
    D.Enter(46,v12);
    Exit;
  B6204:
    D.Release(1);
    begin D.Step(6132); goto B6132 end;
  B6208:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := v2 and not (15);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) - (39));
    v6 := v5 and (15);
    v7 := v3 or (v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Pool()+165;
    v10 := D.Reserve(0);
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := LongInt(Int64(v11) - (32));
    D.Store(v12);
    v13 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v9);
    D.ResultWord(2);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 6239;
    D.Enter(46,v13);
    Exit;
  B6239:
    D.Release(1);
    begin D.Step(6132); goto B6132 end;
  B6243:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(6260); goto B6260 end else begin D.Step(6246); goto B6246 end;
  B6246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6255); goto B6255 end else begin D.Step(6249); goto B6249 end;
  B6249:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RolDWord(Cardinal(v1),30 and 31));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Ports[Word(v2)] := v3;
    begin D.Step(6255); goto B6255 end;
  B6255:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6384); goto B6384 end;
  B6260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6266); goto B6266 end else begin D.Step(6263); goto B6263 end;
  B6263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(6266); goto B6266 end;
  B6266:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6384); goto B6384 end;
  B6271:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(6288); goto B6288 end else begin D.Step(6274); goto B6274 end;
  B6274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6283); goto B6283 end else begin D.Step(6277); goto B6277 end;
  B6277:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RolDWord(Cardinal(v1),30 and 31));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Ports[Word(v2)] := v3;
    begin D.Step(6283); goto B6283 end;
  B6283:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(6384); goto B6384 end;
  B6288:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6294); goto B6294 end else begin D.Step(6291); goto B6291 end;
  B6291:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(6294); goto B6294 end;
  B6294:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(6384); goto B6384 end;
  B6299:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(6321); goto B6321 end else begin D.Step(6302); goto B6302 end;
  B6302:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6309); goto B6309 end else begin D.Step(6305); goto B6305 end;
  B6305:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(6331); goto B6331 end;
  B6309:
    v1 := D.Pool()+166;
    v2 := -(1);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6319;
    D.Enter(46,v3);
    Exit;
  B6319:
    begin D.Step(6331); goto B6331 end;
  B6321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6328); goto B6328 end else begin D.Step(6324); goto B6324 end;
  B6324:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(6331); goto B6331 end;
  B6328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(6331); goto B6331 end;
  B6331:
    v1 := D.Pool()+167;
    v2 := -(1);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6341;
    D.Enter(46,v3);
    Exit;
  B6341:
    begin D.Step(6384); goto B6384 end;
  B6343:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Pool()+168;
    v4 := -(1);
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 6356;
    D.Enter(46,v5);
    Exit;
  B6356:
    begin D.Step(6384); goto B6384 end;
  B6358:
    v1 := D.Pool()+169;
    v2 := -(1);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6368;
    D.Enter(46,v3);
    Exit;
  B6368:
    D.ReturnFrame();
    Exit;
  B6369:
    v1 := D.Argument();
    begin D.Step(6370); goto B6370 end;
  B6370:
    v1 := D.Pool()+172;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6382;
    D.Enter(46,v4);
    Exit;
  B6382:
    D.Release(1);
    begin D.Step(6384); goto B6384 end;
  B6384:
    v1 := D.Pool()+173;
    v2 := -(1);
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6394;
    D.Enter(46,v3);
    Exit;
  B6394:
    begin D.Step(6078); goto B6078 end;
  end;
  procedure Routine1;
  label B6397, B6408, B6418, B6430, B6431, B6436, B6441, B6445, B6458, B6462, B6464, B6466, B6468, B6470, B6480, B6482, B6484, B6486, B6488, B6494, B6498, B6511, B6515, B6517, B6519, B6521, B6523;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      6397: goto B6397;
      6408: goto B6408;
      6418: goto B6418;
      6430: goto B6430;
      6431: goto B6431;
      6436: goto B6436;
      6441: goto B6441;
      6445: goto B6445;
      6458: goto B6458;
      6462: goto B6462;
      6464: goto B6464;
      6466: goto B6466;
      6468: goto B6468;
      6470: goto B6470;
      6480: goto B6480;
      6482: goto B6482;
      6484: goto B6484;
      6486: goto B6486;
      6488: goto B6488;
      6494: goto B6494;
      6498: goto B6498;
      6511: goto B6511;
      6515: goto B6515;
      6517: goto B6517;
      6519: goto B6519;
      6521: goto B6521;
      6523: goto B6523;
    else D.Trap('invalid continuation') end;
  B6397:
    D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Reserve(12);
    D.Words[D.Check(D.Frame^+7)] := v2;
    PC := 6408;
    D.Enter(11,D.Frame^);
    Exit;
  B6408:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+13)] := v2;
    D.Words[D.Check(D.Frame^+14)] := 0;
    PC := 6418;
    D.Enter(26,D.Frame^);
    Exit;
  B6418:
    D.Mask^ := 0;
    v1 := D.Pool()+267;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6430;
    D.Enter(46,D.Frame^);
    Exit;
  B6430:
    PC := 6431;
    D.Enter(12,D.Frame^);
    Exit;
  B6431:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    if v1=0 then begin D.Step(6470); goto B6470 end else begin D.Step(6436); goto B6436 end;
  B6436:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 6441;
    D.Enter(13,D.Frame^);
    Exit;
  B6441:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(6462); goto B6462 end else begin D.Step(6445); goto B6445 end;
  B6445:
    v1 := D.Pool()+275;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6458;
    D.Enter(46,D.Frame^);
    Exit;
  B6458:
    D.Release(1);
    begin D.Step(6430); goto B6430 end;
  B6462:
    PC := 6464;
    D.Enter(23,D.Frame^);
    Exit;
  B6464:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6523); goto B6523 end else begin D.Step(6466); goto B6466 end;
  B6466:
    PC := 6468;
    D.Enter(47,D.Frame^);
    Exit;
  B6468:
    begin D.Step(6430); goto B6430 end;
  B6470:
    v1 := D.Pool()+280;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 6480;
    D.Enter(46,D.Frame^);
    Exit;
  B6480:
    PC := 6482;
    D.Enter(23,D.Frame^);
    Exit;
  B6482:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6488); goto B6488 end else begin D.Step(6484); goto B6484 end;
  B6484:
    PC := 6486;
    D.Enter(47,D.Frame^);
    Exit;
  B6486:
    begin D.Step(6430); goto B6430 end;
  B6488:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 6494;
    D.Enter(21,D.Frame^);
    Exit;
  B6494:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(6515); goto B6515 end else begin D.Step(6498); goto B6498 end;
  B6498:
    v1 := D.Pool()+287;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6511;
    D.Enter(46,D.Frame^);
    Exit;
  B6511:
    D.Release(1);
    begin D.Step(6430); goto B6430 end;
  B6515:
    PC := 6517;
    D.Enter(23,D.Frame^);
    Exit;
  B6517:
    v1 := D.Argument();
    if v1=0 then begin D.Step(6523); goto B6523 end else begin D.Step(6519); goto B6519 end;
  B6519:
    PC := 6521;
    D.Enter(47,D.Frame^);
    Exit;
  B6521:
    begin D.Step(6430); goto B6430 end;
  B6523:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6524, B6525, B6528;
  begin
    case PC of
      6524: goto B6524;
      6525: goto B6525;
      6528: goto B6528;
    else D.Trap('invalid continuation') end;
  B6524:
    PC := 6525;
    D.Enter(1,D.Frame^);
    Exit;
  B6525:
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 6528;
    D.TransferProcess();
    Exit;
  B6528:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    192..208: Routine2;
    212..224: Routine3;
    227..294: Routine4;
    295..404: Routine5;
    409..480: Routine6;
    482..553: Routine7;
    555..727: Routine8;
    729..788: Routine9;
    789..1126: Routine10;
    1128..1345: Routine11;
    1346..1382: Routine12;
    1384..1440: Routine13;
    1441..1469: Routine14;
    1478..1505: Routine15;
    1513..1656: Routine16;
    1665..1852: Routine17;
    1861..1925: Routine18;
    1932..2246: Routine19;
    2248..2316: Routine20;
    2317..2400: Routine21;
    2401..2413: Routine22;
    2432..2463: Routine23;
    2465..2476: Routine25;
    2480..2500: Routine24;
    2501..2501: Routine26;
    2573..2604: Routine27;
    2605..2605: Routine29;
    2620..2863: Routine30;
    2864..3059: Routine31;
    3060..3261: Routine32;
    3262..3276: Routine34;
    3297..3416: Routine33;
    3431..3917: Routine35;
    3918..4399: Routine36;
    4400..4572: Routine37;
    4573..4596: Routine38;
    4601..4616: Routine40;
    4628..4902: Routine41;
    4903..5039: Routine42;
    5040..5176: Routine43;
    5177..5386: Routine44;
    5387..5625: Routine39;
    5627..5661: Routine45;
    5663..6040: Routine28;
    6041..6054: Routine46;
    6055..6394: Routine47;
    6397..6523: Routine1;
    6524..6528: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
